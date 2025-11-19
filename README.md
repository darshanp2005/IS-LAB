# Information Security Laboratory - MATLAB Implementation

**Student:** Darshan Prajapati (23BIT064)  
**Course:** Information Security Laboratory  
**Semester:** 5  

This repository contains MATLAB implementations of various cryptographic algorithms and security concepts covered in the Information Security Laboratory course.

## 📁 Folder Structure & Topics

```
ISLab/
├── README.md                     # Project documentation
├── Lab0/                        # MATLAB Fundamentals
│   └── first.m                  # Basic MATLAB functions and operations
├── Lab1/                        # Caesar Cipher
│   ├── cipher.m                 # Caesar cipher encryption
│   └── encryptdecrypt.m         # Caesar cipher encryption & decryption
├── Lab2/                        # Monoalphabetic Cipher
│   └── Monoalpha.m              # Monoalphabetic substitution cipher
├── Lab3/                        # Mathematical Foundations
│   ├── euclidian.m              # Euclidean algorithm for GCD
│   ├── extee.m                  # Extended Euclidean algorithm
│   ├── extendedeucli.m          # Extended Euclidean implementation
│   └── gcd_name.m               # GCD computation methods
├── Lab4/                        # Advanced Substitution Ciphers
│   ├── Affine.m                 # Affine cipher implementation
│   └── multiplic.m              # Multiplicative cipher
├── Lab5/                        # Transposition Ciphers
│   ├── colum.m                  # Columnar transposition cipher
│   └── rail.m                   # Rail fence cipher
├── Lab6/                        # Matrix-based Ciphers
│   └── Hill.m                   # Hill cipher implementation
├── Lab7/                        # Classical Ciphers
│   └── playfair.m               # Playfair cipher
├── Lab8/                        # Stream Ciphers
│   └── vernam.m                 # Vernam cipher (One-time pad)
├── Lab9/                        # Galois Field Operations
│   └── Gfield.m                 # Polynomial multiplication in GF(2^8)
└── Lab10/                       # Computational Algorithms
    └── square.m                 # Fast exponentiation (Square & Multiply)
```

## 🔐 Cryptographic Topics Covered

### **Lab 0: MATLAB Fundamentals**
- **Topic:** Basic MATLAB Programming
- **Files:** `first.m`
- **Concepts:** MATLAB syntax, variables, functions, basic operations

### **Lab 1: Caesar Cipher**
- **Topic:** Shift Cipher / Caesar Cipher
- **Files:** `cipher.m`, `encryptdecrypt.m`
- **Concepts:** 
  - Character shifting with modular arithmetic
  - Encryption and decryption processes
  - ASCII value manipulation

### **Lab 2: Monoalphabetic Cipher**
- **Topic:** Simple Substitution Cipher
- **Files:** `Monoalpha.m`
- **Concepts:**
  - One-to-one character mapping
  - 26-character key validation
  - Substitution encryption/decryption

### **Lab 3: Mathematical Foundations**
- **Topic:** Number Theory & GCD Algorithms
- **Files:** `euclidian.m`, `extee.m`, `extendedeucli.m`, `gcd_name.m`
- **Concepts:**
  - Euclidean algorithm for Greatest Common Divisor
  - Extended Euclidean algorithm
  - Modular arithmetic foundations

### **Lab 4: Advanced Substitution Ciphers**
- **Topic:** Multiplicative & Affine Ciphers
- **Files:** `Affine.m`, `multiplic.m`
- **Concepts:**
  - Multiplicative cipher with coprime keys
  - Affine cipher (combination of multiplicative and additive)
  - Modular inverse calculations

### **Lab 5: Transposition Ciphers**
- **Topic:** Classical Transposition Methods
- **Files:** `colum.m` (Columnar), `rail.m` (Rail Fence)
- **Concepts:**
  - Columnar transposition with key-based column ordering
  - Rail fence cipher with zigzag pattern
  - Position-based encryption

### **Lab 6: Matrix-based Ciphers**
- **Topic:** Hill Cipher
- **Files:** `Hill.m`
- **Concepts:**
  - Matrix multiplication in modular arithmetic
  - Key matrix and plaintext vector operations
  - Linear algebra in cryptography

### **Lab 7: Classical Ciphers**
- **Topic:** Playfair Cipher
- **Files:** `playfair.m`
- **Concepts:**
  - 5×5 key matrix generation
  - Digraph encryption rules
  - Position-based substitution

### **Lab 8: Stream Ciphers**
- **Topic:** Vernam Cipher (One-Time Pad)
- **Files:** `vernam.m`
- **Concepts:**
  - XOR-based encryption
  - Perfect secrecy with random keys
  - Binary operations in cryptography

### **Lab 9: Galois Field Mathematics**
- **Topic:** Finite Field Operations
- **Files:** `Gfield.m`
- **Concepts:**
  - Polynomial multiplication in GF(2^8)
  - Irreducible polynomials
  - Galois field arithmetic (used in AES)

### **Lab 10: Computational Algorithms**
- **Topic:** Fast Exponentiation
- **Files:** `square.m`
- **Concepts:**
  - Square-and-multiply algorithm
  - Efficient modular exponentiation
  - Optimization techniques for large numbers

## 🚀 How to Use

1. **Prerequisites:** MATLAB installed on your system
2. **Running Labs:** Navigate to the specific lab folder and run the `.m` files
3. **Input Format:** Each program will prompt for required inputs (keys, plaintext, etc.)
4. **Output:** Programs display both encryption and decryption results

## 📝 Key Learning Outcomes

- **Classical Cryptography:** Understanding historical encryption methods
- **Mathematical Foundations:** Number theory, modular arithmetic, linear algebra
- **Algorithm Implementation:** Translating cryptographic concepts to code
- **Security Analysis:** Strengths and weaknesses of different cipher types
- **Modern Applications:** Foundation concepts used in contemporary cryptography

## 🔧 Technical Details

- **Language:** MATLAB
- **Encryption Types:** Symmetric key cryptography
- **Character Set:** Primarily English alphabet (A-Z)
- **Key Management:** Various key formats (numeric, string, matrix)

---

**Note:** This is an educational implementation for learning purposes. These classical ciphers are not suitable for real-world security applications due to their inherent weaknesses.
