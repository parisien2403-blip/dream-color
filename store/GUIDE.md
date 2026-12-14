# Mettre Dream Color sur Google Play et Amazon

## 1. Créer la clé de signature (une seule fois)

Cette clé prouve que l'application vient de toi. Garde-la précieusement : sans elle, impossible de publier une mise à jour.

Sur un ordinateur avec Java installé :

    keytool -genkey -v -keystore dreamcolor.jks -alias dreamcolor -keyalg RSA -keysize 2048 -validity 10000

Puis transforme-la en texte :

    base64 -w0 dreamcolor.jks > dreamcolor.txt

## 2. Donner la clé à GitHub

Sur GitHub, dans le dépôt dream-color : Settings › Secrets and variables › Actions › New repository secret. Crée ces 4 secrets :

• KEYSTORE_BASE64 : le contenu du fichier dreamcolor.txt
• KEYSTORE_PASSWORD : le mot de passe de la clé
• KEY_ALIAS : dreamcolor
• KEY_PASSWORD : le mot de passe de la clé

## 3. Fabriquer l'application

Sur GitHub, onglet Actions › Application Android › Run workflow.

Au bout de 5 à 10 minutes, en bas de la page du résultat :
• DreamColor-test-apk : à installer directement sur ton téléphone pour tester
• DreamColor-boutiques : DreamColor.aab pour Google Play, DreamColor.apk pour Amazon

## 4. Google Play

• Compte développeur : 25 $ une seule fois, sur play.google.com/console
• Créer l'application, langue française, application gratuite ou payante
• Envoyer DreamColor.aab dans « Production »
• Remplir la fiche avec store/fiche-boutique.md et les images du dossier store
• Public cible : cocher 6-8 ans et 9-12 ans, ce qui active le programme « Conçu pour les familles »
• Sécurité des données : « Aucune donnée collectée ni partagée »
• Publicités : « Non »
• Classification du contenu : questionnaire, réponses « Non » partout

## 5. Amazon Appstore

• Compte gratuit sur developer.amazon.com
• Ajouter une application Android, envoyer DreamColor.apk
• Mêmes textes et images que pour Google Play
• Public : enfants, aucune collecte de données

## 6. Mettre à jour l'application

Change le numéro de version dans package.json (par exemple 1.1.0), puis relance l'étape 3. Le numéro de compilation augmente tout seul.
