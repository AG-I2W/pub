# Account Management Application - Figma Flow Diagram Guide

## Overview
This document provides detailed specifications and layouts for creating professional flow diagrams in Figma for the Account Management application. It includes design specifications, component libraries, and step-by-step instructions.

---

## 1. Figma Setup & Design System

### 1.1 Canvas Setup
- **Canvas Size**: 1920x1080 (Desktop), 375x812 (Mobile)
- **Grid System**: 8px base grid
- **Margins**: 64px on desktop, 16px on mobile
- **Color Palette**: Material Design 3.0 inspired

### 1.2 Color Palette
```
Primary Colors:
• Primary Blue: #1976D2
• Primary Dark: #0D47A1
• Primary Light: #BBDEFB

Secondary Colors:
• Secondary Green: #388E3C
• Secondary Orange: #F57C00
• Secondary Purple: #7B1FA2

Neutral Colors:
• Text Primary: #212121
• Text Secondary: #757575
• Background: #FAFAFA
• Surface: #FFFFFF
• Border: #E0E0E0

Status Colors:
• Success: #4CAF50
• Warning: #FF9800
• Error: #F44336
• Info: #2196F3
```

### 1.3 Typography
```
Headings:
• H1: Inter 32px Bold
• H2: Inter 24px Bold
• H3: Inter 20px Semibold
• H4: Inter 16px Semibold

Body Text:
• Body Large: Inter 16px Regular
• Body Medium: Inter 14px Regular
• Body Small: Inter 12px Regular

UI Text:
• Button: Inter 14px Medium
• Caption: Inter 11px Regular
• Overline: Inter 10px Bold
```

---

## 2. Component Library for Figma

### 2.1 Basic Shapes & Components

#### Flow Chart Shapes
```
Rectangle (Process): 120x60px, 8px border radius
Diamond (Decision): 120x80px diamond shape
Oval (Start/End): 120x60px, 30px border radius
Circle (Connector): 40x40px circle
Hexagon (Manual Process): 120x60px hexagon
Parallelogram (Input/Output): 120x60px slanted

Colors:
• Process: #E3F2FD (Light Blue)
• Decision: #FFF3E0 (Light Orange)
• Start/End: #4CAF50 (Green)
• Input/Output: #F3E5F5 (Light Purple)
```

#### Connectors & Arrows
```
Arrow Line: 2px stroke, #757575
Arrow Head: 12x8px triangle
Curved Connector: 2px stroke with bezier curves
Dotted Line: 2px stroke, dashed pattern
```

#### Container Frames
```
Section Frame: 
• Stroke: 2px, #E0E0E0
• Corner Radius: 12px
• Background: #FAFAFA
• Padding: 24px

Highlight Frame:
• Stroke: 2px, #1976D2
• Corner Radius: 12px
• Background: #E3F2FD
• Padding: 24px
```

### 2.2 Icon Library
Create these icons at 24x24px:
- User: Person outline
- Account: Key icon
- Family: Group of people
- Vault: Lock/safe icon
- Settings: Gear icon
- Security: Shield icon
- Mobile: Phone icon
- Desktop: Monitor icon
- Web: Globe icon
- API: Code brackets
- Database: Cylinder icon
- Email: Envelope icon

---

## 3. Main Application Flow Diagram

### 3.1 Layout Structure (1920x1080)
```
Title Area (Top 120px):
• Title: "Account Management Application Flow"
• Subtitle: "User Journey & System Architecture"
• Date: October 16, 2025

Main Content Area (960px height):
• Left Section (480px): User Flow
• Right Section (480px): System Architecture
• Center (960px): Detailed Process Flow

Legend Area (Bottom 80px):
• Shape meanings
• Color coding
• Status indicators
```

### 3.2 User Authentication Flow
**Position**: Top-left quadrant (0, 120) to (480, 400)

```
Components Layout:
1. Start Oval (40, 160): "User Opens App"
2. Decision Diamond (40, 240): "Authenticated?"
3. Process Rectangle (200, 200): "Login Screen"
4. Process Rectangle (200, 280): "Dashboard"
5. Process Rectangle (360, 240): "Register"

Connections:
• Start → Decision (vertical arrow)
• Decision → Login (horizontal arrow, "No")
• Decision → Dashboard (horizontal arrow, "Yes")
• Login → Dashboard (curved arrow)
• Register → Login (curved arrow)

Colors:
• Start/Dashboard: #4CAF50
• Decision: #FFF3E0
• Login/Register: #E3F2FD
```

### 3.3 Account Management Flow
**Position**: Top-right quadrant (480, 120) to (960, 400)

```
Components Layout:
1. Process (520, 160): "Account List"
2. Decision (640, 160): "User Action"
3. Process (760, 120): "Add Account"
4. Process (760, 160): "Edit Account"
5. Process (760, 200): "Delete Account"
6. Process (760, 240): "Share Account"

Connections:
• Account List → User Action
• User Action → Add/Edit/Delete/Share (multiple arrows)
• All actions → Account List (return arrows)

Labels on Arrows:
• "Add", "Edit", "Delete", "Share"
```

### 3.4 Family Management Flow
**Position**: Bottom-left quadrant (0, 400) to (480, 680)

```
Components Layout:
1. Process (40, 440): "Family Dashboard"
2. Decision (160, 440): "Family Action"
3. Process (280, 400): "Create Family"
4. Process (280, 440): "Join Family"
5. Process (280, 480): "Manage Members"
6. Process (280, 520): "Share Accounts"

Connections:
• Family Dashboard → Family Action
• Family Action branches to all options
• Return paths to dashboard

Color Coding:
• Family-related: #F3E5F5 (Light Purple)
```

---

## 4. System Architecture Diagram

### 4.1 Layer Structure (960x680)
**Position**: Center-right area

```
Layer 1 - UI Layer (Top, 960x100):
Components:
• Web App (100x80): Icon + "Web UI"
• Mobile App (200x80): Icon + "Mobile UI"  
• Desktop App (300x80): Icon + "Desktop UI"

Layer 2 - API Gateway (200px below UI):
Component:
• API Gateway (480x80): Center positioned
• Auth Service (200x60): Left of gateway
• Load Balancer (200x60): Right of gateway

Layer 3 - Business Services (200px below API):
Components in row:
• User Service (150x80)
• Account Service (150x80)
• Family Service (150x80)
• Vault Service (150x80)
• Security Service (150x80)

Layer 4 - Data Layer (Bottom):
Components:
• SQL Database (200x80): Left
• Redis Cache (200x80): Center
• File Storage (200x80): Right

Connections:
• Vertical arrows between layers
• Horizontal connections within layers
• Dotted lines for external services
```

### 4.2 Data Flow Arrows
```
Arrow Specifications:
• Width: 3px
• Color: #1976D2
• Style: Solid for main flow, dashed for optional
• Arrow heads: 16x12px

Flow Direction:
• UI → API Gateway (downward)
• API Gateway → Services (downward)
• Services → Data Layer (downward)
• Bidirectional arrows for read/write operations
```

---

## 5. Mobile App Flow Diagram

### 5.1 Mobile Screen Flow (375x812 canvas)
**Create separate artboard for mobile view**

```
Screen Layout Vertical:
1. Splash Screen (375x200)
2. Login Screen (375x200)
3. Dashboard (375x200)
4. Account List (375x200)

Screen Components:
• Screen Frame: 375x667 (iPhone dimensions)
• Status Bar: 375x44
• Navigation Bar: 375x64
• Content Area: 375x559
• Tab Bar: 375x83

Transitions:
• Slide animations (represented by curved arrows)
• Modal presentations (represented by dotted arrows)
• Tab switches (represented by horizontal arrows)
```

### 5.2 Mobile Navigation Pattern
```
Tab Navigation (Bottom):
• Dashboard Tab (75x83)
• Accounts Tab (75x83)
• Families Tab (75x83)
• Vaults Tab (75x83)
• Profile Tab (75x83)

Stack Navigation:
• Header with back button
• Screen title
• Action buttons (right side)

Drawer Navigation (Side):
• User profile area (375x120)
• Menu items (375x440)
• Settings/logout (375x80)
```

---

## 6. Database Schema Diagram

### 6.1 Entity Relationship Layout
**Position**: Separate artboard (1600x1200)

```
Table Representation:
• Table Box: 200x variable height
• Header: Table name (background: #1976D2, text: white)
• Fields: Field name + type (background: white)
• Primary Key: Bold text + key icon
• Foreign Key: Italic text + arrow icon

Main Tables Layout:
Users (200, 100)
UserAccounts (600, 100)
Categories (1000, 100)
Families (200, 400)
FamilyMembers (600, 400)
SharedVaults (1000, 400)

Relationship Lines:
• One-to-Many: Line with crow's foot
• Many-to-Many: Line with crow's feet on both ends
• Foreign Key: Dashed line with arrow
```

### 6.2 Table Design Template
```
Table Header:
• Height: 40px
• Background: #1976D2
• Text: White, 16px Bold
• Icon: 20x20px database icon

Field Rows:
• Height: 32px
• Background: Alternating white/#F5F5F5
• Text: #212121, 14px Regular
• Icons: 16x16px for key types

Borders:
• Table border: 2px #E0E0E0
• Row borders: 1px #E0E0E0
```

---

## 7. Step-by-Step Figma Instructions

### 7.1 Creating the Component Library
1. **Create a new Figma file** named "Account Management - Flow Diagrams"
2. **Set up pages**:
   - Page 1: "Components & Style Guide"
   - Page 2: "Application Flow"
   - Page 3: "System Architecture"
   - Page 4: "Mobile Flow"
   - Page 5: "Database Schema"

3. **Create Master Components** (Page 1):
   ```
   Process Rectangle:
   • Rectangle tool → 120x60px
   • Corner radius: 8px
   • Fill: #E3F2FD
   • Stroke: 2px #1976D2
   • Text: 14px Inter Medium, center aligned
   
   Decision Diamond:
   • Polygon tool → Create diamond shape
   • Size: 120x80px
   • Fill: #FFF3E0
   • Stroke: 2px #FF9800
   • Text: 12px Inter Medium, center aligned
   
   Start/End Oval:
   • Ellipse tool → 120x60px
   • Fill: #E8F5E8
   • Stroke: 2px #4CAF50
   • Text: 14px Inter Medium, center aligned
   ```

4. **Create Arrows and Connectors**:
   ```
   Arrow Line:
   • Line tool → 2px stroke
   • Color: #757575
   • End arrow: Triangle 12x8px
   
   Curved Connector:
   • Pen tool → Create curved path
   • Stroke: 2px #757575
   • End arrow: Triangle
   ```

### 7.2 Building the Application Flow
1. **Set up main artboard**: 1920x1080px
2. **Add title section**: Text layers with hierarchy
3. **Place components**: Use master components and create instances
4. **Connect with arrows**: Use line tool and arrow components
5. **Add labels**: Text layers for arrow labels and annotations
6. **Group related elements**: Use frames to organize sections

### 7.3 Creating Interactive Prototypes
1. **Select frames** to make them interactive
2. **Add interactions**:
   - On Click → Navigate to → Next screen
   - Transition: Smart Animate
   - Duration: 300ms
   - Easing: Ease Out
3. **Test prototype**: Use Present mode to validate flow

---

## 8. Export Specifications

### 8.1 Export Settings
```
For Development:
• Format: SVG (for scalable icons)
• Format: PNG 2x (for high-res images)
• Include: All artboards

For Documentation:
• Format: PDF (for complete document)
• Format: PNG 1x (for web use)
• Quality: High

For Presentation:
• Format: PNG 2x (for presentations)
• Background: Transparent or white
• Include: Individual flows and complete diagram
```

### 8.2 File Organization
```
Figma File Structure:
📁 Account Management Flow
  📄 01-Style-Guide
  📄 02-User-Authentication-Flow
  📄 03-Account-Management-Flow
  📄 04-Family-Management-Flow
  📄 05-System-Architecture
  📄 06-Mobile-App-Flow
  📄 07-Database-Schema
  📄 08-Component-Library
```

---

## 9. Advanced Figma Features

### 9.1 Auto Layout Usage
```
Use Auto Layout for:
• Button groups (horizontal spacing: 16px)
• Navigation menus (vertical spacing: 8px)
• Card layouts (padding: 24px)
• Lists (vertical spacing: 12px)

Settings:
• Direction: Vertical/Horizontal as needed
• Spacing: 8px, 16px, or 24px based on hierarchy
• Padding: Consistent with design system
• Alignment: Center or stretch as appropriate
```

### 9.2 Constraints and Responsive Design
```
Frame Constraints:
• Top and Left: Fixed for positioned elements
• Left and Right: Stretch for full-width elements
• Center: For centered content
• Scale: For proportional scaling

Responsive Behavior:
• Mobile: Stack vertically, full width
• Tablet: 2-column layout
• Desktop: Multi-column with sidebars
```

### 9.3 Component Variants
```
Button Component Variants:
• State: Default, Hover, Pressed, Disabled
• Size: Small (32px), Medium (40px), Large (48px)
• Type: Primary, Secondary, Text

Process Box Variants:
• Type: Process, Decision, Start, End
• State: Normal, Highlighted, Error
• Size: Small, Medium, Large
```

---

This comprehensive guide provides everything needed to create professional, scalable flow diagrams in Figma that accurately represent the Account Management application's architecture and user flows. The designs will be consistent, maintainable, and ready for both development handoff and stakeholder presentations.