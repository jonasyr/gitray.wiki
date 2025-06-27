```
   ██████╗ ██╗████████╗██████╗  █████╗ ██╗   ██╗
  ██╔════╝ ██║╚══██╔══╝██╔══██╗██╔══██╗╚██╗ ██╔╝
  ██║  ███╗██║   ██║   ██████╔╝███████║ ╚████╔╝ 
  ██║   ██║██║   ██║   ██╔══██╗██╔══██║  ╚██╔╝  
  ╚██████╔╝██║   ██║   ██║  ██║██║  ██║   ██║   
   ╚═════╝ ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   
    Official Wiki of the GitRay Repository!
```
>**Back to [Home](https://github.com/jonasyr/gitray/wiki)**
---

## Table of Contents

- [Description](#description)
- [Implementation](#implementation)
- [Structure](#structure)
    - [Project path and file name](#project-path-and-file-name)
    - [Related files](#related-files)
- [UML-Diagrams](#uml-diagrams)
    - [Package diagram](#package-diagram)
    - [Activity diagram](#activity-diagram)
    - [Object diagram](#object-diagram)
    - [Class diagram](#class-diagram)

## Description

**Overview of Error Handler Middleware:**
- Central error handling middleware for the Express.js backend application
- Catches and processes all unhandled errors in the middleware chain
- Provides structured error responses with appropriate HTTP status codes
- Integrates with logging and metrics systems for error tracking
- Differentiates between known GitrayError instances and unknown errors

## Implementation

**What does this feature/component exactly:**
- Logs detailed error information including stack traces, request paths, method, and user types using the logger service
- Records detailed error metrics with severity classification (warning for GitrayError, critical for unknown errors)
- Tracks user impact assessment (degraded for known errors, blocking for unknown errors)
- Updates service health scores for the 'api' service with error rate tracking
- Records failed feature usage based on the request path's second segment
- Determines user type from request headers (api, ui, admin, unknown) for analytics
- Returns structured JSON error responses with error message and code for GitrayError instances
- Falls back to HTTP 500 with generic message for unknown/unexpected errors
- Suggests recovery actions through the metrics system (defaulting to 'retry')

**What is the trigger of this feature/component:**
- Any unhandled error thrown by previous middleware or route handlers
- Explicitly thrown GitrayError instances with specific error codes
- Unexpected application errors or exceptions
- Database connection failures, validation errors, or service unavailability

**What happens with the GUI:**
- Frontend receives structured JSON error responses
- Error messages are displayed to users in appropriate UI components
- HTTP status codes help determine the severity and type of error
- Known errors show specific user-friendly messages

**What happens in the background/Backend:**
- Error details are logged with comprehensive context including error message, stack trace, request path, HTTP method, and determined user type
- Detailed error metrics are recorded with classification:
  - Severity: 'warning' for GitrayError instances, 'critical' for unknown errors
  - User Impact: 'degraded' for known errors, 'blocking' for unknown errors
  - Recovery Action: 'retry' is suggested for all errors
- Service health scores are updated for the 'api' service with error rate incremented and immediate response time (0ms)
- Failed feature usage is tracked by extracting the feature name from the request path (second URL segment)
- User type is determined from request headers using getUserType() function to categorize users as 'api', 'ui', 'admin', or 'unknown'
- All metrics integration enables comprehensive monitoring, alerting, and analytics for error patterns and system reliability

## Structure

### Project path and file name

**Error Handler Middleware:**
- File name: `errorHandler.ts`
- Project path: `apps/backend/src/middlewares/errorHandler.ts`

**Unit-Test:**
- File name: `errorHandler.unit.test.ts`
- Project path: `apps/backend/__tests__/unit/middlewares/errorHandler.unit.test.ts`
- Note: Test coverage needs enhancement to include metrics service mocking and testing of all error handler functionality

### Related files

1. File name and project path: `apps/backend/src/services/logger.ts` - Logging service used for error logging
2. File name and project path: `packages/shared-types/src/index.ts` - GitrayError types and HTTP status constants
3. File name and project path: `apps/backend/src/services/metrics.ts` - Metrics recording and service health tracking
4. File name and project path: `apps/backend/src/index.ts` - Main application file where middleware is registered

## UML-Diagrams

### Package diagram

```plantuml
@startuml ErrorHandler Package Diagram
!theme plain
skinparam packageStyle rectangle
skinparam linetype ortho
skinparam defaultFontSize 12
skinparam packageFontSize 14
skinparam componentFontSize 11

package "GitRay Backend Application" #LightBlue {
    package "Middleware Layer" #LightGreen {
        component [Error Handler] #White
        component [Request ID] #White
        component [Validation] #White
        component [Memory Pressure] #White
    }
    
    package "Services" #LightCyan {
        component [Logger Service] #White
        component [Metrics Service] #White
    }
    
    package "Routing Layer" #LightYellow {
        component [Commit Routes] #White
        component [Repository Routes] #White
        component [Health Routes] #White
    }
}

package "Shared Types Package" #Wheat {
    component [GitrayError Classes] #White
    component [HTTP Status Constants] #White
    component [Interface Definitions] #White
}

package "External Monitoring" #LightGray {
    component [Prometheus Metrics] #White
    component [Log Aggregation] #White
}

' Relationships
[Error Handler] --> [Logger Service] : logs error details
[Error Handler] --> [Metrics Service] : records error metrics
[Error Handler] --> [GitrayError Classes] : handles known errors
[Error Handler] --> [HTTP Status Constants] : uses status codes
[Commit Routes] --> [Error Handler] : throws errors
[Repository Routes] --> [Error Handler] : throws errors
[Health Routes] --> [Error Handler] : throws errors
[Metrics Service] --> [Prometheus Metrics] : exports metrics
[Logger Service] --> [Log Aggregation] : sends logs

note bottom of [Error Handler] #E8F5E8
  **Central Error Processing**
  - Catches all unhandled errors
  - Differentiates GitrayError from unknown errors
  - Provides structured JSON responses
  - Integrates with monitoring systems
end note
@enduml
```

### Activity diagram

```plantuml
@startuml ErrorHandler Activity Diagram
!theme plain
skinparam defaultFontSize 11
skinparam activityFontSize 10
skinparam backgroundColor white
skinparam activityBackgroundColor #E6F3FF
skinparam activityBorderColor #4A90E2
skinparam activityStartColor #5CB85C
skinparam activityEndColor #D9534F

start

#LightBlue:Express middleware chain throws error;
#LightBlue:Error Handler receives error object;

:Determine user type from request headers;
note right
  Uses getUserType() to categorize:
  - api, ui, admin, unknown
end note

#LightYellow:Log error details with context;
note right
  Logs: message, stack trace,
  path, method, user type
end note

fork
    #LightCyan:Record detailed error metrics;
    note right
      - Severity: warning/critical
      - User Impact: degraded/blocking
      - Recovery Action: retry
    end note
fork again
    #Wheat:Update service health score;
    note right
      - Increment error rate
      - Set response time to 0ms
    end note
fork again
    #Lavender:Record failed feature usage;
    note right
      Extract feature from URL path
      Track usage analytics
    end note
end fork

if (Error is GitrayError instance?) then (yes)
    #LightGreen:Extract status code and error code;
    #LightGreen:Return structured JSON response;
    note right
      {
        "error": "message",
        "code": "ERROR_CODE"
      }
    end note
else (no)
    #LightPink:Set HTTP 500 status;
    #MistyRose:Return generic error message;
    note right
      {
        "error": "An internal error occurred"
      }
    end note
endif

:Send response to client;
stop

note bottom #FFE4B5
  **Error Processing Flow**
  - Comprehensive logging and metrics
  - Parallel metric recording
  - Structured error responses
  - User type analytics
end note
@enduml
```

### Object diagram

```plantuml
@startuml ErrorHandler Object Diagram
!theme plain
skinparam linetype ortho
skinparam objectBorderThickness 2
skinparam defaultFontSize 10
skinparam objectFontSize 9
skinparam backgroundColor white
skinparam objectBackgroundColor #F8F9FA

object "gitrayError : GitrayError" as gitrayErr #LightPink {
    message: "Repository not found"
    statusCode: 404
    code: "REPOSITORY_ERROR"
    name: "RepositoryError"
    stack: "RepositoryError: Repository not found\n    at /src/services/gitService.js:42:11"
}

object "request : Request" as req #LightBlue {
    path: "/api/repositories/invalid-repo"
    method: "GET"
    headers: {
        "user-agent": "Mozilla/5.0 (Chrome)",
        "x-api-key": undefined
    }
}

object "response : Response" as res #LightCyan {
    statusCode: 404
    body: {
        "error": "Repository not found",
        "code": "REPOSITORY_ERROR"
    }
}

object "logEntry : LogEntry" as log #LightYellow {
    level: "error"
    message: "Error occurred"
    context: {
        error: "Repository not found",
        path: "/api/repositories/invalid-repo",
        method: "GET",
        userType: "ui"
    }
    timestamp: "2025-06-27T14:30:15.123Z"
}

object "metricRecord : ErrorMetric" as metric #Wheat {
    component: "api"
    error_category: "validation"
    error_severity: "warning"
    user_impact: "degraded"
    recovery_action: "retry"
    repo_type: "unknown"
    timestamp: "2025-06-27T14:30:15.125Z"
}

object "healthScore : ServiceHealth" as health #Lavender {
    service: "api"
    errorRate: 1
    responseTime: 0
    timestamp: "2025-06-27T14:30:15.126Z"
}

object "featureUsage : FeatureMetric" as feature #LightGray {
    feature: "repositories"
    userType: "ui"
    success: false
    action: "api_call"
    timestamp: "2025-06-27T14:30:15.127Z"
}

' Relationships
req ||--o gitrayErr : triggers
gitrayErr ||--o res : generates
gitrayErr ||--o log : creates
gitrayErr ||--o metric : records
req ||--o health : updates
req ||--o feature : tracks

note top of gitrayErr #FFE4B5
  **Runtime Error Instance**
  Shows actual GitrayError during
  repository lookup failure with
  structured error response
end note

note bottom of metric #E8F5E8
  **Comprehensive Metrics**
  Parallel recording of error details,
  service health, and feature usage
  for monitoring and analytics
end note
@enduml
```

### Class diagram

```plantuml
@startuml ErrorHandler Class Diagram
!theme plain
skinparam linetype ortho
skinparam defaultFontSize 10
skinparam classFontSize 11
skinparam backgroundColor white
skinparam classBackgroundColor #F8F9FA
skinparam classBorderColor #6C757D

package "Express Framework" #LightGray {
    interface ErrorRequestHandler #White {
        + (err: Error, req: Request, res: Response, next: NextFunction): void
    }
    
    class Request #White {
        + path: string
        + method: string
        + headers: Record<string, string>
    }
    
    class Response #White {
        + status(code: number): Response
        + json(body: object): Response
    }
}

package "Error Handler Module" #LightBlue {
    class ErrorHandler #White {
        - logger: Logger
        + errorHandler(err: Error, req: Request, res: Response, next: NextFunction): void
        - handleGitrayError(err: GitrayError, res: Response): void
        - handleUnknownError(err: Error, res: Response): void
    }
}

package "Shared Types" #LightCyan {
    abstract class GitrayError #White {
        + message: string
        + statusCode: number
        + code?: string
        + name: string
        + stack?: string
        + constructor(message: string, statusCode?: number, code?: string)
    }
    
    class ValidationError #White {
        + errors?: any[]
        + constructor(message: string, errors?: any[])
    }
    
    class RepositoryError #White {
        + repoUrl?: string
        + constructor(message: string, repoUrl?: string)
    }
    
    class TransactionRollbackError #White {
        + transactionId?: string
        + failedOperations?: string[]
        + constructor(message: string, transactionId?: string, failedOperations?: string[])
    }
    
    enum HTTP_STATUS #White {
        OK = 200
        BAD_REQUEST = 400
        NOT_FOUND = 404
        INTERNAL_SERVER_ERROR = 500
    }
}

package "Services" #LightYellow {
    interface Logger #White {
        + error(message: string, context: object): void
    }
    
    class MetricsService #White {
        + recordDetailedError(component: string, error: Error, context: object): void
        + updateServiceHealthScore(service: string, metrics: object): void
        + getUserType(req: Request): string
        + recordFeatureUsage(feature: string, userType: string, success: boolean, action: string): void
    }
}

package "Types & Interfaces" #Wheat {
    interface ErrorContext #White {
        + userImpact?: 'blocking' | 'degraded' | 'none'
        + recoveryAction?: 'retry' | 'fallback' | 'manual'
        + severity?: 'critical' | 'warning' | 'info'
    }
    
    interface ServiceHealthMetrics #White {
        + errorRate: number
        + responseTime: number
    }
}

' Inheritance relationships
GitrayError <|-- ValidationError
GitrayError <|-- RepositoryError
GitrayError <|-- TransactionRollbackError

' Implementation relationships
ErrorHandler ..|> ErrorRequestHandler : implements
ErrorHandler --> Logger : uses
ErrorHandler --> MetricsService : uses
ErrorHandler --> GitrayError : handles
ErrorHandler --> HTTP_STATUS : uses

' Dependency relationships
MetricsService --> ErrorContext : uses
MetricsService --> ServiceHealthMetrics : uses
ErrorHandler --> Request : processes
ErrorHandler --> Response : modifies

note top of ErrorHandler #E8F5E8
  **Central Error Processing**
  - Implements Express ErrorRequestHandler
  - Differentiates GitrayError types
  - Integrates logging and metrics
  - Returns structured responses
end note

note bottom of GitrayError #FFE4B5
  **Structured Error Hierarchy**
  - Base class for known application errors
  - Includes HTTP status codes and error codes
  - Enables specific error handling strategies
end note
@enduml
```