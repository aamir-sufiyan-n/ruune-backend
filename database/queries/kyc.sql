
    -- name: CreateKYCVerification :one
    INSERT INTO kyc_verifications (
        user_id, legal_first_name, legal_last_name,
        date_of_birth, nationality,
        address_line1, address_line2, city,
        state, postal_code, country,
        document_type, document_number_hash,
        document_front_url, document_back_url, selfie_url,
        version
    ) VALUES (
        $1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15,$16,
        COALESCE(
            (SELECT MAX(version) + 1 FROM kyc_verifications WHERE user_id = $1),
            1
        )
    ) RETURNING *;

    -- name: GetLatestKYCByUserID :one
    SELECT * FROM kyc_verifications
    WHERE user_id = $1
    ORDER BY version DESC
    LIMIT 1;

    -- name: GetKYCByID :one
    SELECT * FROM kyc_verifications
    WHERE id = $1;

    -- name: GetPendingKYCList :many
    SELECT * FROM kyc_verifications
    WHERE status = 'pending'
    ORDER BY submitted_at ASC
    LIMIT $1 OFFSET $2;

    -- name: ApproveKYC :one
    UPDATE kyc_verifications
    SET 
        status = 'approved',
        reviewer_id = $2,
        reviewed_at = NOW(),
        updated_at = NOW()
    WHERE id = $1
    RETURNING *;

    -- name: RejectKYC :one
    UPDATE kyc_verifications
    SET 
        status = 'rejected',
        rejection_reason = $3,
        reviewer_id = $2,
        reviewed_at = NOW(),
        updated_at = NOW()
    WHERE id = $1
    RETURNING *;

    -- name: GetKYCHistoryByUserID :many
    SELECT * FROM kyc_verifications
    WHERE user_id = $1
    ORDER BY version DESC
    LIMIT $1 OFFSET $2;  