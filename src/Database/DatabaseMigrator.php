<?php

declare(strict_types=1);

namespace Ttpryg\CartEngine\Database;

use PDO;

class DatabaseMigrator
{
    public function __construct(private readonly PDO $pdo, private readonly ?string $schemaPath = null) {}

    public function migrate(): void
    {
        if ($this->schemaPath !== null) {
            $path = $this->schemaPath;
        } else {
            $driver = (string) $this->pdo->getAttribute(PDO::ATTR_DRIVER_NAME);
            $schemaFile = $driver === 'sqlite' ? 'schema.sqlite.sql' : 'schema.sql';
            $path = __DIR__.'/../../database/'.$schemaFile;
        }
        if (! is_file($path) || ! is_readable($path)) {
            throw new \RuntimeException("Unable to load cart-engine schema file: {$path}");
        }

        $sql = file_get_contents($path);
        if ($sql === false) {
            throw new \RuntimeException("Unable to load cart-engine schema file: {$path}");
        }

        $this->pdo->exec($sql);
    }
}
