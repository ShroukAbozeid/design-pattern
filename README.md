# Ruby Design Patterns

A collection of small Ruby examples demonstrating common Gang of Four design patterns. Each example is self-contained and prints its behavior when run.

## Examples

| Pattern | Example | Description |
| --- | --- | --- |
| Singleton | [Simple singleton](singleton/simple_singleton/main.rb) | Reuses a single logger instance. |
| Singleton | [Threaded singleton](singleton/threaded_singleton/main.rb) | Creates one database instance safely across threads. |
| Factory | [Simple factory](factory/simple_factory/main.rb) | Selects a user registration handler by type. |
| Factory | [Factory method](factory/factory_method/main.rb) | Uses separate registration classes for each user type. |
| Factory | [Abstract factory](factory/abstract_factory/main.rb) | Coordinates payment, customer, and refund implementations for Stripe and PayPal. |
| Strategy | [E-commerce](strategy/ecommerce/main.rb) | Switches pricing discounts and payment methods at runtime. |
| Observer | [News publisher](observer/news/main.rb) | Publishes articles to subscribed readers and a newsletter service. |
| Decorator | [HTTP client](decorator/request/main.rb) | Adds logging and retry behavior to an HTTP client. |
| Decorator | [Rack middleware](decorator/rack/main.rb) | Builds an application stack with authentication, timing, and logging middleware. |

## Requirements

- Ruby 3.0 or newer
- No external gems are required for the examples

## Running the examples

Run any example directly with Ruby:

```bash
ruby singleton/simple_singleton/main.rb
ruby singleton/threaded_singleton/main.rb
ruby factory/simple_factory/main.rb
ruby factory/factory_method/main.rb
ruby factory/abstract_factory/main.rb
ruby strategy/ecommerce/main.rb
ruby observer/news/main.rb
ruby decorator/request/main.rb
ruby decorator/rack/main.rb
```

## Repository structure

```text
.
├── decorator/       # Decorator pattern examples
├── factory/         # Factory, factory method, and abstract factory examples
├── observer/        # Observer pattern example
├── singleton/       # Singleton pattern examples
└── strategy/        # Strategy pattern example
```
