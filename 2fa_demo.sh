
#!/bin/bash

# ==========================================
# TWO-FACTOR AUTHENTICATION (2FA) DEMO
# Developed Using Bash Scripting
# Operating System: Kali Linux
# ==========================================

# User Credentials
USERNAME="name"
PASSWORD="name123"

# Maximum Login Attempts
MAX_ATTEMPTS=3

clear

printf '%s\n' "=============================================="
printf '%s\n' "       TWO-FACTOR AUTHENTICATION SYSTEM"
printf '%s\n' "=============================================="
printf '\n'
printf '%s\n' "Welcome to the Secure Login Portal"
printf '%s\n' "Please enter your login credentials."
printf '\n'

# ==========================================
# FIRST FACTOR: USERNAME AND PASSWORD
# ==========================================

LOGIN_SUCCESS=0

for ((i=1; i<=MAX_ATTEMPTS; i++))
do
    printf '%s\n' "----------------------------------------------"
    printf '%s\n' "             PASSWORD AUTHENTICATION"
    printf '%s\n' "----------------------------------------------"

    read -r -p "Enter Username: " entered_username
    read -r -s -p "Enter Password: " entered_password
    printf '\n'

    if [[ "$entered_username" == "$USERNAME" && "$entered_password" == "$PASSWORD" ]]
    then
        printf '\n'
        printf '%s\n' "[SUCCESS] Username verified."
        printf '%s\n' "[SUCCESS] Password verified."

        LOGIN_SUCCESS=1
        break
    else
        printf '\n'
        printf '%s\n' "[ERROR] Invalid username or password."
        printf 'Attempts remaining: %d\n' "$((MAX_ATTEMPTS-i))"
    fi
done

# Stop if password authentication fails

if [[ "$LOGIN_SUCCESS" -ne 1 ]]
then
    printf '\n'
    printf '%s\n' "=============================================="
    printf '%s\n' "             ACCESS DENIED"
    printf '%s\n' "=============================================="
    printf '%s\n' "Maximum login attempts exceeded."
    exit 1
fi

# ==========================================
# SECOND FACTOR: OTP AUTHENTICATION
# ==========================================

printf '\n'
printf '%s\n' "=============================================="
printf '%s\n' "             OTP AUTHENTICATION"
printf '%s\n' "=============================================="

# Generate a six-digit random OTP

random_number=$(od -An -N4 -tu4 /dev/urandom)
OTP=$(printf '%06d' "$((random_number % 1000000))")

# Display OTP for demonstration purposes

printf '\n'
printf '%s\n' "[INFO] Your demonstration OTP is:"
printf '%s\n' "$OTP"
printf '\n'

OTP_SUCCESS=0

for ((i=1; i<=MAX_ATTEMPTS; i++))
do
    read -r -p "Enter 6-digit OTP: " entered_otp

    if [[ "$entered_otp" == "$OTP" ]]
    then
        printf '\n'
        printf '%s\n' "[SUCCESS] OTP verified successfully."

        OTP_SUCCESS=1
        break
    else
        printf '\n'
        printf '%s\n' "[ERROR] Invalid OTP."
        printf 'Attempts remaining: %d\n' "$((MAX_ATTEMPTS-i))"
    fi
done

# ==========================================
# FINAL AUTHENTICATION RESULT
# ==========================================

printf '\n'
printf '%s\n' "=============================================="

if [[ "$OTP_SUCCESS" -eq 1 ]]
then
    printf '%s\n' "       TWO-FACTOR AUTHENTICATION PASSED"
    printf '%s\n' "=============================================="
    printf '\n'
    printf '%s\n' "Welcome, name!"
    printf '%s\n' "Your identity has been successfully verified."
    printf '%s\n' "Access Granted."
else
    printf '%s\n' "       TWO-FACTOR AUTHENTICATION FAILED"
    printf '%s\n' "=============================================="
    printf '\n'
    printf '%s\n' "OTP verification failed."
    printf '%s\n' "Access Denied."
fi

printf '\n'
printf '%s\n' "=============================================="
printf '%s\n' "          THANK YOU FOR USING 2FA"
printf '%s\n' "=============================================="
