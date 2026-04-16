# ECANDA - E-commerce Mobile pour le Gabon

Application mobile e-commerce cross-platform (Android & iOS) pour le marché gabonais.

## Fonctionnalités

- **Client**: Recherche produits, panier, commandes, paiement mobile
- **Vendeur**: Gestion boutique, produits, commandes
- **Livreur**: Acceptation livraisons, suivi GPS, revenus
- **Admin**: Dashboard, gestion utilisateurs, modération

## Technologies

- **Framework**: Flutter (Dart)
- **Backend**: Firebase (Auth, Firestore, Functions, Storage, FCM)
- **Architecture**: Clean Architecture + BLoC/Cubit

## Installation

```bash
# Cloner le projet
cd ECANDA

# Installer les dépendances
flutter pub get

# Lancer l'émulateur
flutter run

# Build APK debug
flutter build apk --debug

# Build APK release
flutter build apk --release
```

## Configuration Firebase

1. Créer un projet Firebase sur https://console.firebase.google.com
2. Activer Authentication, Firestore, Storage, Cloud Messaging
3. Télécharger google-services.json et placer dans android/app/
4. Configurer les Firestore Security Rules

## Structure du projet

```
lib/
├── core/           # Constants, Errors, Utils, Network
├── features/
│   ├── auth/      # Authentication
│   ├── catalog/   # Produits, Boutiques, Catégories
│   ├── orders/    # Commandes, Panier
│   ├── delivery/  # Livraisons, Tracking
│   ├── payments/  # MoovMoney, Airtel Money, Stripe
│   └── admin/     # Dashboard, Gestion
├── app_router.dart
└── main.dart
```

## Paiements

- **MoovMoney**: Intégration via Firebase Cloud Functions
- **Airtel Money**: Intégration via Firebase Cloud Functions
- **Stripe**: flutter_stripe SDK

## License

Propriétaire - ECANDA Gabon