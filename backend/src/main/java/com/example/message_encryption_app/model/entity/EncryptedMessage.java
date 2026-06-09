package com.example.message_encryption_app.model.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

@Entity
@Table(name = "encrypted_messages", indexes = {
    @Index(name = "idx_encrypted_messages_user_id", columnList = "user_id"),
    @Index(name = "idx_encrypted_messages_user_created", columnList = "user_id, created_at DESC")
})
@Data
@NoArgsConstructor
@AllArgsConstructor
public class EncryptedMessage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    @NotNull(message = "User cannot be null")
    private User user;

    @Column(nullable = false, columnDefinition = "TEXT")
    @NotBlank(message = "Encrypted content cannot be blank")
    private String encryptedContent;

    @Column(nullable = false, length = 50)
    @NotBlank(message = "Encryption algorithm cannot be blank")
    private String encryptionAlgorithm;

    @CreationTimestamp
    @Column(nullable = false)
    private LocalDateTime createdAt;
}
