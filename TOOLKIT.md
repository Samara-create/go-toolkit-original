# Getting Started with Go – A Beginner's Guide

## 1. Title & Objective

**Getting Started with Go – A Beginner's Guide**

### What technology did you choose?
Go (also known as Golang) - a statically typed, compiled programming language developed by Google.

### Why did you choose it?
- **Simplicity**: Clean, readable syntax that's easy to learn
- **Performance**: Compiled language with excellent performance
- **Concurrency**: Built-in support for concurrent programming
- **Growing popularity**: Widely used in cloud computing, microservices, and DevOps
- **Strong ecosystem**: Excellent standard library and third-party packages

### What's the end goal?
Build a simple REST API web server that demonstrates core Go concepts and can be easily extended by beginners.

## 2. Quick Summary of the Technology

### What is Go?
Go is a statically typed, compiled programming language designed for simplicity, efficiency, and reliability. It was created by Google engineers Robert Griesemer, Rob Pike, and Ken Thompson in 2009.

### Where is it used?
- **Backend services**: Web APIs, microservices
- **Cloud computing**: Docker, Kubernetes, Terraform
- **DevOps tools**: Monitoring, logging, automation
- **System programming**: Network tools, databases
- **Command-line tools**: Fast, efficient CLI applications

### One real-world example
Docker, the popular containerization platform, is built using Go. It demonstrates Go's ability to handle complex system-level programming while maintaining simplicity.

## 3. System Requirements

### OS
- Linux (Ubuntu 18.04+)
- macOS (10.14+)
- Windows (10+)

### Tools/Editors required
- Go 1.19 or later
- Text editor (VS Code, Vim, Emacs, etc.)
- Terminal/Command line

### Packages
- No additional packages required for basic setup
- We'll use `github.com/gorilla/mux` for HTTP routing (installed via `go mod`)

## 4. Installation & Setup Instructions

### Step 1: Install Go
```bash
# Download Go from https://golang.org/dl/
# Or use package manager:

# Ubuntu/Debian
sudo apt update
sudo apt install golang-go

# macOS (with Homebrew)
brew install go

# Windows
# Download from https://golang.org/dl/ and run installer
```

### Step 2: Verify Installation
```bash
go version
# Should output: go version go1.21.x linux/amd64
```

### Step 3: Set up Workspace (Optional)
```bash
# Create project directory
mkdir go-toolkit
cd go-toolkit

# Initialize Go module
go mod init go-toolkit
```

### Step 4: Install Dependencies
```bash
# Install the HTTP router
go get github.com/gorilla/mux
```

## 5. Minimal Working Example

### What the example does
Our example creates a simple REST API server with the following features:
- Welcome endpoint
- Health check endpoint
- User management (CRUD operations)
- JSON request/response handling
- Error handling

### Code with inline comments

```go
package main

import (
	"encoding/json"
	"fmt"
	"log"
	"net/http"
	"strconv"
	"time"

	"github.com/gorilla/mux"
)

// User represents a user in our system
type User struct {
	ID        int       `json:"id"`
	Name      string    `json:"name"`
	Email     string    `json:"email"`
	CreatedAt time.Time `json:"created_at"`
}

// In-memory storage for demo purposes
var users []User
var nextID = 1

func main() {
	// Initialize with some sample data
	users = []User{
		{ID: 1, Name: "John Doe", Email: "john@example.com", CreatedAt: time.Now()},
		{ID: 2, Name: "Jane Smith", Email: "jane@example.com", CreatedAt: time.Now()},
	}
	nextID = 3

	// Create a new router
	r := mux.NewRouter()

	// Define routes
	r.HandleFunc("/", homeHandler).Methods("GET")
	r.HandleFunc("/health", healthHandler).Methods("GET")
	r.HandleFunc("/users", getUsersHandler).Methods("GET")
	r.HandleFunc("/users", createUserHandler).Methods("POST")
	r.HandleFunc("/users/{id}", getUserHandler).Methods("GET")

	// Start the server
	fmt.Println("🚀 Go server starting on http://localhost:8080")
	log.Fatal(http.ListenAndServe(":8080", r))
}

// homeHandler handles the root route
func homeHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	response := map[string]string{
		"message": "Welcome to Go API Server!",
		"version": "1.0.0",
		"status":  "running",
	}
	json.NewEncoder(w).Encode(response)
}

// healthHandler provides a health check endpoint
func healthHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	response := map[string]string{
		"status":    "healthy",
		"timestamp": time.Now().Format(time.RFC3339),
	}
	json.NewEncoder(w).Encode(response)
}

// getUsersHandler returns all users
func getUsersHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(users)
}

// createUserHandler creates a new user
func createUserHandler(w http.ResponseWriter, r *http.Request) {
	var newUser User
	if err := json.NewDecoder(r.Body).Decode(&newUser); err != nil {
		http.Error(w, "Invalid JSON", http.StatusBadRequest)
		return
	}

	// Assign ID and timestamp
	newUser.ID = nextID
	newUser.CreatedAt = time.Now()
	nextID++

	// Add to users slice
	users = append(users, newUser)

	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusCreated)
	json.NewEncoder(w).Encode(newUser)
}

// getUserHandler returns a specific user by ID
func getUserHandler(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	id, err := strconv.Atoi(vars["id"])
	if err != nil {
		http.Error(w, "Invalid user ID", http.StatusBadRequest)
		return
	}

	// Find user by ID
	for _, user := range users {
		if user.ID == id {
			w.Header().Set("Content-Type", "application/json")
			json.NewEncoder(w).Encode(user)
			return
		}
	}

	http.Error(w, "User not found", http.StatusNotFound)
}
```

### Expected output
When you run `go run main.go`, you should see:
```
🚀 Go server starting on http://localhost:8080
📋 Available endpoints:
   GET  /         - Welcome message
   GET  /health   - Health check
   GET  /users    - List all users
   POST /users    - Create a new user
   GET  /users/{id} - Get user by ID
```

## 6. AI Prompt Journal

### Prompt 1: Basic Go HTTP Server Setup
**Prompt used:**
"Help me create a simple HTTP server in Go that can handle basic routes and return JSON responses. I want to learn Go's net/http package and basic web development concepts."

**AI's response summary:**
The AI provided a comprehensive example showing how to use Go's built-in `net/http` package to create a basic web server with route handling and JSON responses.

**Your evaluation of its helpfulness:**
Extremely helpful! The AI explained the core concepts clearly and provided working code that I could immediately run and understand.

### Prompt 2: Adding HTTP Router and Better Structure
**Prompt used:**
"I have a basic Go HTTP server, but I want to add better routing capabilities and organize my code better. Can you show me how to use a router library like Gorilla Mux and structure my code with separate handler functions?"

**AI's response summary:**
The AI suggested using Gorilla Mux for better routing and showed how to organize code with separate handler functions, making the code more maintainable and professional.

**Your evaluation of its helpfulness:**
Very helpful! The AI provided a clear upgrade path from basic HTTP handling to a more structured approach with external routing.

### Prompt 3: JSON Handling and Error Management
**Prompt used:**
"I want to add JSON request/response handling and proper error management to my Go server. Show me how to handle POST requests with JSON data and return appropriate HTTP status codes."

**AI's response summary:**
The AI demonstrated JSON encoding/decoding, proper error handling with HTTP status codes, and how to structure responses consistently.

**Your evaluation of its helpfulness:**
Excellent! The AI covered all the essential aspects of building a proper REST API with Go, including error handling patterns.

### Prompt 4: Go Module Management
**Prompt used:**
"How do I manage dependencies in Go? I want to add external packages and ensure my project can be easily shared with others."

**AI's response summary:**
The AI explained Go modules, `go.mod` files, and how to use `go get` to manage dependencies, making the project portable and reproducible.

**Your evaluation of its helpfulness:**
Perfect! The AI provided a clear explanation of Go's modern dependency management system.

## 7. Common Issues & Fixes

### Issue 1: "go: cannot find main module"
**Problem:** Running `go run main.go` fails with module not found error.

**Solution:**
```bash
# Initialize a Go module
go mod init go-toolkit
```

### Issue 2: "package github.com/gorilla/mux: no required module provides package"
**Problem:** Import error for external packages.

**Solution:**
```bash
# Download the dependency
go get github.com/gorilla/mux

# Or run go mod tidy to download all dependencies
go mod tidy
```

### Issue 3: "undefined: mux" or import errors
**Problem:** Package not properly imported or module not initialized.

**Solution:**
```bash
# Make sure go.mod exists
ls go.mod

# If not, initialize module
go mod init go-toolkit

# Download dependencies
go mod tidy
```

### Issue 4: Port already in use
**Problem:** "bind: address already in use" error.

**Solution:**
```bash
# Find process using port 8080
lsof -i :8080

# Kill the process
kill -9 <PID>

# Or change port in main.go
log.Fatal(http.ListenAndServe(":8081", r))
```

### Issue 5: JSON unmarshaling errors
**Problem:** "invalid character" errors when parsing JSON.

**Solution:**
- Ensure JSON is valid
- Check struct field names match JSON keys
- Use `json` tags for field mapping:
```go
type User struct {
    ID   int    `json:"id"`
    Name string `json:"name"`
}
```

## 8. References

### Official Documentation
- [Go Official Website](https://golang.org/)
- [Go Documentation](https://golang.org/doc/)
- [Go by Example](https://gobyexample.com/)
- [Effective Go](https://golang.org/doc/effective_go.html)

### Tutorials and Learning Resources
- [Go Tour](https://tour.golang.org/) - Interactive Go tutorial
- [Go Playground](https://play.golang.org/) - Online Go compiler
- [Gorilla Mux Documentation](https://github.com/gorilla/mux)

### Video Resources
- [Go Programming Language - YouTube Playlist](https://www.youtube.com/playlist?list=PLoILbKo9rG3skRCrHLxvjCqb7wfSrB_xy)
- [Building REST APIs with Go - YouTube Tutorial](https://www.youtube.com/watch?v=SonwZ6F5fF0)

### Helpful Blog Posts
- [Go Web Programming](https://astaxie.gitbooks.io/build-web-application-with-golang/)
- [Building Web Applications with Go](https://github.com/astaxie/build-web-application-with-golang)

### Community Resources
- [Go Forum](https://forum.golangbridge.org/)
- [r/golang Reddit](https://www.reddit.com/r/golang/)
- [Go Slack Community](https://gophers.slack.com/)

## 9. Testing the API

### Using curl commands:

```bash
# Test welcome endpoint
curl http://localhost:8080/

# Test health check
curl http://localhost:8080/health

# Get all users
curl http://localhost:8080/users

# Create a new user
curl -X POST http://localhost:8080/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Alice Johnson","email":"alice@example.com"}'

# Get specific user
curl http://localhost:8080/users/1
```

### Expected Responses:

**GET /**
```json
{
  "message": "Welcome to Go API Server!",
  "version": "1.0.0",
  "status": "running"
}
```

**GET /health**
```json
{
  "status": "healthy",
  "timestamp": "2024-10-01T10:30:00Z"
}
```

**GET /users**
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com",
    "created_at": "2024-10-01T10:30:00Z"
  },
  {
    "id": 2,
    "name": "Jane Smith",
    "email": "jane@example.com",
    "created_at": "2024-10-01T10:30:00Z"
  }
]
```

## 10. Next Steps for Learning

1. **Add Database Integration**: Replace in-memory storage with a real database
2. **Add Authentication**: Implement JWT or session-based authentication
3. **Add Middleware**: Implement logging, CORS, rate limiting
4. **Add Tests**: Write unit tests and integration tests
5. **Add Configuration**: Use environment variables and config files
6. **Add Docker**: Containerize your application
7. **Add Documentation**: Generate API documentation with Swagger

## 11. Conclusion

This toolkit provides a solid foundation for learning Go through hands-on practice. The simple REST API demonstrates core Go concepts while remaining accessible to beginners. The AI prompts were instrumental in learning the language quickly and efficiently, providing clear explanations and working examples.

Go's simplicity and powerful standard library make it an excellent choice for beginners, while its performance and concurrency features make it suitable for production applications. This project can serve as a stepping stone to more complex Go applications and microservices development.