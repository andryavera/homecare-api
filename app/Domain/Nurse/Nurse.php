<?php

namespace App\Domain\Nurse;

class Nurse
{
    public function __construct(
        public readonly int $id,
        public readonly string $uuid,
        public readonly int $userId,
        public string $licenseNumber,
        public string $specialization,
        
    ) {
    }
}