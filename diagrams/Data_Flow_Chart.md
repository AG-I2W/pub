# Account Management Application - Data Flow Chart

## Overview
This document presents a simplified flowchart showing how data flows through the Account Management application. The chart illustrates the complete journey of data from user input through processing, storage, and back to the user interface.

---

## Main Data Flow Diagram

```mermaid
flowchart TD
    %% User Interface Layer
    A[👤 User Interface<br/>Web/Mobile/Desktop] --> B{🔐 User Authenticated?}
    
    %% Authentication Flow
    B -->|No| C[📝 Login/Register Form]
    C --> D[🔍 Validate Credentials]
    D --> E{✅ Valid?}
    E -->|No| C
    E -->|Yes| F[🎫 Generate JWT Token]
    F --> G[📱 Dashboard]
    B -->|Yes| G
    
    %% Main Application Flow
    G --> H{📋 User Action}
    
    %% Account Management Flow
    H -->|Manage Accounts| I[🏦 Account Operations]
    I --> J{📊 Operation Type}
    J -->|Create| K[➕ Add New Account]
    J -->|Read| L[👁️ View Accounts]
    J -->|Update| M[✏️ Edit Account]
    J -->|Delete| N[🗑️ Remove Account]
    
    %% Family Management Flow
    H -->|Family Features| O[👨‍👩‍👧‍👦 Family Operations]
    O --> P{👥 Family Action}
    P -->|Create Family| Q[🏠 Create New Family]
    P -->|Join Family| R[🤝 Join Existing Family]
    P -->|Share Account| S[🔗 Share Account Data]
    P -->|Manage Members| T[👤 Member Management]
    
    %% Vault Operations
    H -->|Secure Vault| U[🔒 Vault Operations]
    U --> V{💎 Vault Action}
    V -->|Store Secret| W[📄 Add Secure Data]
    V -->|Retrieve Secret| X[🔓 Access Secure Data]
    V -->|Update Secret| Y[🔄 Modify Secure Data]
    
    %% Data Processing Layer
    K --> Z[⚙️ API Gateway]
    L --> Z
    M --> Z
    N --> Z
    Q --> Z
    R --> Z
    S --> Z
    T --> Z
    W --> Z
    X --> Z
    Y --> Z
    
    %% Business Logic Layer
    Z --> AA[🧠 Business Logic Services]
    AA --> BB{🔍 Data Validation}
    BB -->|Invalid| CC[❌ Error Response]
    BB -->|Valid| DD[🔐 Apply Security Rules]
    
    %% Security Processing
    DD --> EE{🛡️ Authorization Check}
    EE -->|Denied| FF[🚫 Access Denied]
    EE -->|Allowed| GG[🔒 Encrypt Sensitive Data]
    
    %% Database Operations
    GG --> HH[💾 Database Operations]
    HH --> II{📚 Operation Type}
    II -->|Write| JJ[(🗄️ SQL Server Database)]
    II -->|Read| KK[(🗄️ SQL Server Database)]
    II -->|Cache| LL[(⚡ Redis Cache)]
    
    %% Response Flow
    JJ --> MM[📤 Database Response]
    KK --> MM
    LL --> MM
    MM --> NN[🔓 Decrypt Data]
    NN --> OO[📋 Format Response]
    OO --> PP[📡 Send to Client]
    PP --> G
    
    %% Error Handling
    CC --> PP
    FF --> PP
    
    %% Audit Trail
    GG --> QQ[📝 Audit Log]
    QQ --> RR[(📊 Audit Database)]
    
    %% External Integrations
    DD --> SS[🌐 External APIs]
    SS --> TT{🔗 Integration Type}
    TT -->|Email| UU[📧 Email Service]
    TT -->|SMS| VV[📱 SMS Service]
    TT -->|Push| WW[🔔 Push Notifications]
    
    UU --> XX[📬 Notification Sent]
    VV --> XX
    WW --> XX
    XX --> PP

    %% Styling
    classDef userInterface fill:#e3f2fd,stroke:#1976d2,stroke-width:2px
    classDef authentication fill:#fff3e0,stroke:#f57c00,stroke-width:2px
    classDef operations fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px
    classDef processing fill:#e8f5e8,stroke:#388e3c,stroke-width:2px
    classDef database fill:#fce4ec,stroke:#c2185b,stroke-width:2px
    classDef security fill:#fff8e1,stroke:#fbc02d,stroke-width:2px
    
    class A,G,H userInterface
    class B,C,D,E,F authentication
    class I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y operations
    class Z,AA,BB,DD,EE,GG,HH,II,MM,NN,OO,PP processing
    class JJ,KK,LL,RR database
    class CC,FF,QQ,SS,TT,UU,VV,WW,XX security
```

---

## Simplified Data Flow Steps

### 1. User Interaction Layer
```
📱 User Input → 🌐 Web/Mobile Interface → 🔐 Authentication Check
```

### 2. Authentication & Authorization
```
🔍 Validate User → 🎫 Generate Token → 🛡️ Check Permissions
```

### 3. Business Logic Processing
```
📥 Receive Request → ✅ Validate Data → 🔒 Apply Security → ⚙️ Process Logic
```

### 4. Data Storage & Retrieval
```
💾 Database Query → 🔐 Encrypt/Decrypt → 📊 Cache Management → 📤 Return Data
```

### 5. Response Delivery
```
📋 Format Response → 📡 Send to Client → 📱 Update UI → 👤 User Sees Result
```

---

## Detailed Data Flow by Feature

### Account Management Data Flow
```mermaid
flowchart LR
    A[👤 User] --> B[📝 Account Form]
    B --> C[🔍 Validate Input]
    C --> D[🔐 Encrypt Data]
    D --> E[(💾 UserAccounts Table)]
    E --> F[📊 Update Cache]
    F --> G[📱 Refresh UI]
    G --> A
    
    classDef input fill:#e3f2fd
    classDef process fill:#e8f5e8
    classDef storage fill:#fce4ec
    classDef output fill:#fff3e0
    
    class A,B,G input
    class C,D,F process
    class E storage
```

### Family Sharing Data Flow
```mermaid
flowchart LR
    A[👥 Family Member] --> B[🔗 Share Request]
    B --> C[🛡️ Check Permissions]
    C --> D[📋 Create Share Record]
    D --> E[(🗄️ FamilySharedAccounts)]
    E --> F[📧 Notify Members]
    F --> G[🔄 Sync Data]
    G --> H[📱 Update All Devices]
    H --> A
    
    classDef family fill:#f3e5f5
    classDef permission fill:#fff8e1
    classDef database fill:#fce4ec
    classDef notification fill:#e8f5e8
    
    class A,H family
    class B,C permission
    class D,E database
    class F,G notification
```

### Security & Vault Data Flow
```mermaid
flowchart LR
    A[🔒 Secure Data] --> B[🔐 AES-256 Encrypt]
    B --> C[🔑 Key Management]
    C --> D[(🏦 SharedVaults Table)]
    D --> E[🛡️ Access Control]
    E --> F[🔓 Decrypt on Request]
    F --> G[📱 Display to User]
    G --> A
    
    classDef security fill:#fff8e1
    classDef encryption fill:#fce4ec
    classDef access fill:#e8f5e8
    
    class A,G security
    class B,C,F encryption
    class D,E access
```

---

## Database Data Flow

### Write Operations Flow
```mermaid
flowchart TD
    A[📥 API Request] --> B[🔍 Validate Data]
    B --> C[🔐 Encrypt Sensitive Fields]
    C --> D[📝 Begin Transaction]
    D --> E[💾 Insert/Update Record]
    E --> F[📊 Update Audit Log]
    F --> G[✅ Commit Transaction]
    G --> H[⚡ Update Cache]
    H --> I[📤 Return Success]
    
    %% Error Handling
    B -->|Invalid| J[❌ Validation Error]
    E -->|Failed| K[🔄 Rollback Transaction]
    K --> L[📤 Return Error]
    J --> L
    
    classDef success fill:#e8f5e8
    classDef error fill:#ffebee
    classDef process fill:#e3f2fd
    
    class A,G,H,I success
    class J,K,L error
    class B,C,D,E,F process
```

### Read Operations Flow
```mermaid
flowchart TD
    A[📥 Data Request] --> B[🔍 Check Cache]
    B -->|Hit| C[⚡ Return Cached Data]
    B -->|Miss| D[💾 Query Database]
    D --> E[🔓 Decrypt Data]
    E --> F[📊 Apply Filters]
    F --> G[⚡ Store in Cache]
    G --> H[📤 Return Data]
    C --> H
    
    classDef cache fill:#fff3e0
    classDef database fill:#fce4ec
    classDef process fill:#e3f2fd
    
    class B,C,G cache
    class D,E database
    class A,F,H process
```

---

## Real-Time Data Synchronization

### WebSocket Data Flow
```mermaid
flowchart LR
    A[📱 Client Action] --> B[🌐 WebSocket Connection]
    B --> C[📡 Broadcast to Family]
    C --> D[🔄 Real-time Sync]
    D --> E[📱 Update All Clients]
    E --> F[👥 Family Members See Changes]
    
    classDef realtime fill:#e8f5e8
    classDef broadcast fill:#fff3e0
    
    class A,E,F realtime
    class B,C,D broadcast
```

---

## Error Handling Data Flow

### Error Processing Pipeline
```mermaid
flowchart TD
    A[❗ Error Occurs] --> B{🔍 Error Type}
    B -->|Validation| C[📝 Log Validation Error]
    B -->|Authentication| D[📝 Log Auth Error]
    B -->|Database| E[📝 Log DB Error]
    B -->|System| F[📝 Log System Error]
    
    C --> G[📧 User Notification]
    D --> H[🔐 Redirect to Login]
    E --> I[🔄 Retry Mechanism]
    F --> J[🚨 Admin Alert]
    
    G --> K[📱 Show Error Message]
    H --> L[📱 Login Screen]
    I --> M[📱 Retry or Error]
    J --> N[📊 Error Dashboard]
    
    classDef error fill:#ffebee
    classDef process fill:#fff3e0
    classDef output fill:#e3f2fd
    
    class A,B error
    class C,D,E,F,G,H,I,J process
    class K,L,M,N output
```

---

## Performance Optimization Data Flow

### Caching Strategy
```mermaid
flowchart LR
    A[📥 User Request] --> B{⚡ Cache Check}
    B -->|Fresh| C[📤 Return Cached]
    B -->|Stale| D[🔄 Background Refresh]
    B -->|Miss| E[💾 Database Query]
    
    D --> F[⚡ Update Cache]
    E --> F
    F --> G[📤 Return Fresh Data]
    
    classDef fast fill:#e8f5e8
    classDef slow fill:#fff3e0
    classDef cache fill:#e3f2fd
    
    class A,C,G fast
    class E slow
    class B,D,F cache
```

---

## Mobile App Specific Data Flow

### Offline Data Sync
```mermaid
flowchart TD
    A[📱 Mobile App] --> B{🌐 Online?}
    B -->|Yes| C[☁️ Sync with Server]
    B -->|No| D[💾 Store Locally]
    
    C --> E[⚡ Update Local Cache]
    D --> F[⏰ Queue for Sync]
    
    F --> G{🌐 Connection Restored?}
    G -->|Yes| H[🔄 Sync Queued Data]
    G -->|No| F
    
    H --> C
    E --> I[📱 Update UI]
    
    classDef online fill:#e8f5e8
    classDef offline fill:#fff3e0
    classDef sync fill:#e3f2fd
    
    class A,C,E,I online
    class D,F offline
    class G,H sync
```

---

This flowchart provides a clear, visual representation of how data moves through the Account Management application, making it easy to understand the complete data journey from user input to final output.