<?php

use Carbon\CarbonImmutable;

class User
{
    public function __construct(
        public readonly int $id,
        public string $name,
        public string $email,
        public UserRole $role,
        public CarbonImmutable $createdAt,
        public CarbonImmutable $updatedAt,
    ) {}

    public static function create(
        int $id,
        string $name,
        string $email,
        UserRole $role,
    ): self {
        return new self(
            id: 0,
            name: $name,
            email: $email,
            role: $role,
            createdAt: CarbonImmutable::now(),
            updatedAt: CarbonImmutable::now(),
        );
    }

    public function isNurse(): bool
    {
        return $this->role === UserRole::NURSE;
    }

    public function isPatient(): bool
    {
        return $this->role === UserRole::PATIENT;
    }
}
