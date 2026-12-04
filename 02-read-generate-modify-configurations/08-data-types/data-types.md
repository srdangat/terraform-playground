# Terraform Variable Data Types

## 1. STRING
A sequence of Unicode characters representing text.

**Example:** `"hello"`

```hcl
variable "name" {
  type    = string
  default = "hello"
}
```

---

## 2. NUMBER
A numeric value (integer or decimal).

**Example:** `10`, `25.5`

```hcl
variable "age" {
  type    = number
  default = 25
}
```

---

## 3. BOOL
A boolean value, either `true` or `false`.

**Example:** `true`

```hcl
variable "is_active" {
  type    = bool
  default = true
}
```

---

## 4. LIST
A sequence of values stored in an ordered collection.

**Example:** `["us-west-1a", "us-west-1c"]`

```hcl
variable "availability_zones" {
  type    = list(string)
  default = ["us-west-1a", "us-west-1c"]
}
```

---

## 5. SET
A collection of unique values without guaranteed ordering.

Duplicate values are automatically removed.

**Example:** `["John", "Alex", "John"]`

```hcl
variable "unique_names" {
  type    = set(string)
  default = ["John", "Alex", "John"]
}
```

---

## 6. MAP
A collection of key-value pairs identified by named keys.

**Example:** `name = "Mabel"`, `age = "52"`

```hcl
variable "person" {
  type = map(string)

  default = {
    name = "Mabel"
    age  = "52"
  }
}
```

---

## 7. NULL
Represents the absence or omission of a value.

**Example:** `null`

```hcl
variable "description" {
  type    = string
  default = null
}
```