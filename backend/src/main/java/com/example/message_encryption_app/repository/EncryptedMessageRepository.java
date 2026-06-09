package com.example.message_encryption_app.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.message_encryption_app.model.entity.EncryptedMessage;

import java.util.Optional;

@Repository
public interface EncryptedMessageRepository extends JpaRepository<EncryptedMessage, Long> {

    /**
     * Find all encrypted messages for a specific user, ordered by creation date (newest first).
     * Supports pagination for efficient retrieval of large message lists.
     *
     * @param userId the ID of the user whose messages to retrieve
     * @param pageable pagination information (page number, size, sort)
     * @return a Page of EncryptedMessage objects belonging to the user
     */
    Page<EncryptedMessage> findByUserIdOrderByCreatedAtDesc(Long userId, Pageable pageable);

    /**
     * Find an encrypted message by its ID and the user ID.
     * This ensures that a user can only access their own messages.
     * Implements user-based access control at the repository level.
     *
     * @param messageId the ID of the encrypted message
     * @param userId the ID of the user (owner)
     * @return an Optional containing the message if found and belongs to the user, empty otherwise
     */
    Optional<EncryptedMessage> findByIdAndUserId(Long messageId, Long userId);
}
