<?php
echo password_hash("Admin@123", PASSWORD_DEFAULT);

// --------------------------------------------------
// Example: Hash a password for RDC staff
// --------------------------------------------------
$user_id = 5; // RDC staff user_id
$plainPassword = "rdc123456"; // the password you want to set

$hashedPassword = password_hash($plainPassword, PASSWORD_DEFAULT);

// Update the database
$stmt = $conn->prepare("UPDATE users SET password_hash=? WHERE user_id=?");
$stmt->bind_param("si", $hashedPassword, $user_id);

if ($stmt->execute()) {
    echo "Password successfully updated for user_id $user_id!";
} else {
    echo "Error updating password: " . $stmt->error;
}

$stmt->close();
$conn->close();
?>