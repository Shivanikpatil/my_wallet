# Polygon ID (Privado ID) Wallet Demo App

A minimal Flutter demo application exercising the core lifecycle of the **Polygon ID Wallet SDK (Privado ID)**. This app demonstrates identity creation, circuit downloading, credential management, and zero-knowledge proof generation.

## 🚀 Features

- **SDK Initialization**: Correctly wired `PolygonIdSdk.init` on startup.
- **Secure Identity**: Create or restore identities with private keys stored in `flutter_secure_storage`.
- **Circuit Management**: Integrated flow for downloading and verifying proof circuits.
- **Credential Wallet**: Import credentials via `iden3comm` messages and list them.
- **ZK Proofs**: Generate proofs for stored credentials based on proof requests.
- **Clean Architecture**: Uses `flutter_bloc` for state management and a repository pattern to isolate SDK calls.

## 🛠 Setup Instructions

### Prerequisites

- **Flutter SDK**: `^3.5.0`
- **Android Studio / VS Code**
- **Git**

### 1. Clone the repository

```bash
git clone <repository-url>
cd my_wallet
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Android Configuration

The Polygon ID SDK requires a minimum SDK version of **24**.

1. Open `android/app/build.gradle`.
2. Ensure `minSdkVersion` is set to `24` or higher.
   ```gradle
   android {
       defaultConfig {
           minSdkVersion 24
           // ...
           multiDexEnabled true
       }
   }
   ```

### 4. Run the App

```bash
flutter run
```

---

## 📖 Usage Guide

### 1. Identity Creation
Upon first launch, click **"Initialize Identity"**. This generates a new DID (Decentralized Identifier). The private key is securely stored and will be used to restore the identity on subsequent launches.

### 2. Downloading Circuits
Before you can generate proofs, the app must download "circuits" from the Polygon ID servers. 
- Navigate to the **Identity** screen.
- Click **"Download Circuits"**.
- Wait for the progress to complete.

### 3. Importing Credentials
To test credential import without a live issuer:
- Use the [Privado ID Issuer Demo](https://issuer-admin.polygonid.me/) to create a credential offer.
- Copy the `iden3comm` JSON message (usually found behind the QR code).
- In the app, go to **Credentials** -> Paste the JSON -> Click **"Import"**.

### 4. Generating Proofs
- Once you have a credential, go to the **Generate Proof** page.
- Paste a proof request (iden3comm) from a verifier.
- The app will generate a ZK proof using your stored credential and circuits.

---

## 🏗 Project Structure

- `lib/core/`: Configuration and Environment (Amoy Testnet).
- `lib/data/`: `PolygonIdRepository` and `SecureKeyStore`.
- `lib/features/`: UI and BLoC logic for Identity, Circuits, Credentials, and Proofs.

## ⚙️ Environment
The app is configured for the **Polygon Amoy Testnet** by default.
- **Blockchain**: Polygon
- **Network**: Amoy
- **RPC**: `https://rpc-amoy.polygon.technology/`
