# ResoudreProblemeCompteSSMS
🗄️ Projet SQL Server – UDM : conception et gestion d’une base de données universitaire avec SQL Server. Le projet couvre la création des tables, relations, clés primaires et étrangères, contraintes, ainsi que la résolution de problèmes d’administration et d’authentification SQL Server.


````markdown
# 🔧 Résolution de l'erreur SQL Server 15404

Lors de l'exécution d'un script SQL Server, j'ai rencontré l'erreur suivante :

```text
Could not obtain information about Windows NT group/user
'ANCIEN_PC\UTILISATEUR'
Error code 0x534
Microsoft SQL Server, Error: 15404
````

## 🔎 Diagnostic

### 1. Vérifier le compte Windows

La première étape consiste à vérifier le compte Windows actuellement utilisé :

```cmd
whoami
```

Exemple de résultat :

```text
NOUVEAU_PC\UTILISATEUR
```

### 2. Vérifier le compte utilisé par SQL Server

Dans SQL Server :

```sql
SELECT
    SUSER_SNAME() AS LoginSQL,
    ORIGINAL_LOGIN() AS LoginOriginal;
```

Exemple de résultat :

```text
NOUVEAU_PC\UTILISATEUR
```

Le compte Windows actuel est donc correctement reconnu par SQL Server.

### 3. Vérifier le propriétaire de la base

Pour identifier le propriétaire de la base concernée :

```sql
SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'MaBaseDeDonnees';
```

Exemple de résultat :

```text
MaBaseDeDonnees    ANCIEN_PC\UTILISATEUR
```

## ❌ Cause du problème

Le propriétaire de la base de données était associé à un **ancien nom de machine** :

```text
ANCIEN_PC\UTILISATEUR
```

alors que la machine utilise maintenant :

```text
NOUVEAU_PC\UTILISATEUR
```

SQL Server essayait donc de résoudre un ancien compte Windows qui n'était plus correctement reconnu.

Cela provoquait l'erreur :

```text
SQL Server Error 15404
Error code 0x534
```

## ✅ Solution

Une solution consiste à modifier le propriétaire de la base vers le compte système SQL Server `sa` :

```sql
USE master;
GO

ALTER AUTHORIZATION ON DATABASE::MaBaseDeDonnees TO sa;
GO
```

Puis vérifier le nouveau propriétaire :

```sql
SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'MaBaseDeDonnees';
```

Résultat attendu :

```text
MaBaseDeDonnees    sa
```

## 📌 À retenir

L'erreur **SQL Server 15404** peut apparaître lorsqu'une base de données possède comme propriétaire un compte Windows qui n'est plus correctement reconnu.

Le problème peut être résumé ainsi :

```text
Ancien propriétaire
ANCIEN_PC\UTILISATEUR
        ↓
        ❌ Compte non résolu

Nouveau propriétaire
sa
        ↓
        ✅
```

Cette correction permet de conserver la base de données, ses tables et ses données sans avoir besoin de la supprimer ou de la recréer.

> 💡 **Conseil :** avant de supprimer une base de données ou de réinstaller SQL Server, vérifiez son propriétaire avec `sys.databases`. Un ancien compte Windows peut être à l'origine de l'erreur 15404.

---

## 🛠️ Commandes utilisées

### Vérifier l'utilisateur Windows

```cmd
whoami
```

### Vérifier le compte SQL Server

```sql
SELECT
    SUSER_SNAME() AS LoginSQL,
    ORIGINAL_LOGIN() AS LoginOriginal;
```

### Vérifier le propriétaire de la base

```sql
SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'MaBaseDeDonnees';
```

### Modifier le propriétaire

```sql
USE master;
GO

ALTER AUTHORIZATION ON DATABASE::MaBaseDeDonnees TO sa;
GO
```

### Vérifier après correction

```sql
SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'MaBaseDeDonnees';
```


>💡 Conseil : avant de supprimer une base ou de réinstaller SQL Server, vérifier le propriétaire de la base avec sys.databases peut permettre d'identifier rapidement ce type de problème.

