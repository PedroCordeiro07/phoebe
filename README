# Phoebe

> A personal AI assistant designed to turn thoughts into organized knowledge and meaningful action.

## About

Phoebe is a personal productivity and thinking assistant focused on capturing ideas, organizing information, managing tasks, and identifying meaningful connections between different aspects of a user's life and projects.

More than a traditional task manager, Phoebe aims to provide continuity between thoughts and actions, helping users preserve context, recognize patterns, and make better use of their information over time.

The project is built around one central principle:

**From thought to action.**

## Current Version

**Development — Initial Architecture**

The initial development phase focuses on establishing the application's architecture, data model, authentication system, and communication between its frontend, backend, and local AI engine.

### Planned Features

- [ ] User registration and authentication
- [ ] Secure session management across devices
- [ ] Board-based workspace organization
- [ ] Conversational interface
- [ ] Local AI inference
- [ ] Persistent conversation history
- [ ] Contextual memory management
- [ ] Global and board-specific memories
- [ ] Task creation and management
- [ ] Insight capture and organization
- [ ] Priority and urgency management
- [ ] Notifications and reminders
- [ ] Context retrieval across sessions
- [ ] Identification of relationships and patterns
- [ ] AI-assisted suggestions and actions

## Core Concepts

### Boards

Independent workspaces designed to organize different projects, topics, and areas of the user's life.

Each Board maintains its own conversational context, tasks, and related insights.

### Memory

A persistent information layer designed to preserve relevant knowledge beyond individual conversations.

Memories can be associated with a specific Board or made globally available across the user's workspaces.

### Tasks

Actionable items with deadlines, statuses, and organizational context.

### Insights

Ideas, observations, and relevant information captured for future reference and potential connections with other stored knowledge.

### Notifications

A system for delivering reminders and keeping users aware of relevant deadlines and scheduled activities.

## Architecture

Phoebe follows a client-server architecture with local AI inference.

The frontend handles user interaction and communicates with the local AI engine, while the backend manages authentication, business rules, data persistence, and authorized operations.

The AI engine is responsible for interpreting user input and reasoning over the context provided to it. It does not directly manage the database or bypass backend authorization.

## Technologies

### Backend
- Java 21
- Spring Boot
- Spring Security
- Spring Data JPA / Hibernate
- Maven
- PostgreSQL
- Flyway

### Frontend
- HTML5
- CSS3
- JavaScript
- Capacitor

### Infrastructure
- Neon (PostgreSQL hosting)
- Render (Backend hosting)
- Git / GitHub

### Security
- JWT-based authentication
- Refresh token rotation
- AES-256-GCM application-level encryption
- HKDF-SHA-256 key derivation
- Secure device token storage

### Artificial Intelligence
- Local LLM inference
- Contextual information retrieval
- Persistent memory management

*Specific local inference technologies and model configurations are subject to implementation.*

## Development Roadmap

### Foundation
- [x] Initial technology stack definition
- [x] Core entity modeling
- [ ] Database schema and migrations
- [ ] Initial backend deployment
- [ ] Frontend foundation
- [ ] Backend API structure

### Authentication and Security
- [ ] Email-based authentication
- [ ] Session management
- [ ] Multi-device authentication
- [ ] Application-level data encryption
- [ ] Resource ownership and access control

### Workspace Management
- [ ] Create and manage Boards
- [ ] Board-specific conversations
- [ ] Persistent message history
- [ ] Global and contextual memory

### Productivity
- [ ] Task management
- [ ] Insight management
- [ ] Deadlines and priorities
- [ ] Notification scheduling

### Intelligence
- [ ] Local LLM integration
- [ ] Context retrieval
- [ ] Memory classification and updates
- [ ] Relationship and pattern identification
- [ ] AI-assisted task and insight management
- [ ] Proactive contextual suggestions

### Mobile Experience
- [ ] Capacitor integration
- [ ] Secure native storage
- [ ] Local notifications
- [ ] Cross-device experience

## Project Structure

```text
phoebe/
├── frontend/
│   ├── index.html
│   ├── assets/
│   ├── css/
│   └── js/
│
├── backend/
│   ├── pom.xml
│   └── src/
│       └── main/
│           ├── java/
│           │   └── br/com/phoebe/
│           │       ├── config/
│           │       ├── controller/
│           │       ├── dto/
│           │       ├── model/
│           │       │   └── enums/
│           │       ├── repository/
│           │       ├── security/
│           │       └── service/
│           └── resources/
│               ├── db/
│               │   └── migration/
│               └── application.properties/
│
└── README.md
```

*The project structure is subject to change as development progresses.*

## Project Philosophy

Phoebe is designed around the idea that information becomes more valuable when it can be connected, understood, and eventually translated into action.

Rather than treating conversations, tasks, and notes as isolated pieces of information, the application aims to maintain meaningful relationships between them.

The goal is not simply to remember more, but to make better use of what is remembered.