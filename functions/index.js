const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

exports.validateLicense = functions.https.onCall(async (data, context) => {
    const key = data.key;
    const hwid = data.hwid;

    if (!key || !hwid) {
        throw new functions.https.HttpsError(
            "invalid-argument",
            "La llave y el HWID son obligatorios."
        );
    }

    const trimmedKey = key.trim();
    const db = admin.firestore();

    // 1. Check if global maintenance is active
    const appConfigSnap = await db.collection("settings").doc("appConfig").get();
    if (appConfigSnap.exists && appConfigSnap.data().isMaintenance === true) {
        throw new functions.https.HttpsError(
            "permission-denied",
            "MANTENIMIENTO, POR FAVOR ESPERE."
        );
    }

    // 2. Query the key
    // The iOS app currently assumes keys are documents where a field `key` == trimmedKey.
    // Or is the document ID the key? In MoonKeyValidator, it queries by field `key`.
    const keysQuery = await db.collection("keys").where("key", "==", trimmedKey).limit(1).get();
    
    if (keysQuery.empty) {
        throw new functions.https.HttpsError(
            "not-found",
            "Llave incorrecta o no encontrada."
        );
    }

    const doc = keysQuery.docs[0];
    const licenseData = doc.data();

    // 3. Check status
    if (licenseData.status) {
        const status = licenseData.status.toLowerCase();
        if (status === "banned") {
            throw new functions.https.HttpsError("permission-denied", "Tu licencia ha sido suspendida.");
        } else if (status === "mantenimiento" || status === "maintenance") {
            throw new functions.https.HttpsError("permission-denied", "MANTENIMIENTO, POR FAVOR ESPERE.");
        }
    }

    // 4. Check expiration
    if (licenseData.expires_at) {
        const expirationDate = licenseData.expires_at.toDate();
        if (expirationDate < new Date()) {
            throw new functions.https.HttpsError("permission-denied", "Tu licencia ha vencido. Por favor, renuévala.");
        }
    }

    // 5. Check HWID Binding (Multi-Dispositivo)
    let maxDevices = Number(licenseData.maxDevices) || 1;
    let hwids = [];
    if (Array.isArray(licenseData.hwids)) {
        hwids = licenseData.hwids;
    } else if (licenseData.hwid) {
        hwids = [licenseData.hwid];
    }

    if (hwids.includes(hwid)) {
        // Dispositivo ya registrado y autorizado
    } else if (hwids.length < maxDevices) {
        // Nuevo dispositivo con cupo disponible
        hwids.push(hwid);
        await doc.ref.update({
            hwids: hwids,
            hwid: hwids[0]
        });
    } else {
        const msg = maxDevices === 1
            ? "Esta licencia pertenece a otro dispositivo."
            : `Límite de dispositivos alcanzado (${hwids.length}/${maxDevices}).`;
        throw new functions.https.HttpsError("permission-denied", msg);
    }

    // 6. Generate Custom Token
    // We use the document ID as the UID so Firestore Rules can match it easily: request.auth.uid == keyId
    const uid = doc.id; 

    // We inject the 'client' claim to differentiate from admins.
    const customClaims = {
        client: true,
        version: "V5.2"
    };

    try {
        const customToken = await admin.auth().createCustomToken(uid, customClaims);
        
        // Retornamos también expires_at para que la app lo muestre
        return {
            token: customToken,
            expires_at: licenseData.expires_at ? licenseData.expires_at.toDate().toISOString() : null
        };
    } catch (error) {
        console.error("Error creating custom token:", error);
        throw new functions.https.HttpsError("internal", "Error interno al generar el token.");
    }
});
