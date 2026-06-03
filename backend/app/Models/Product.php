<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    protected $fillable = [
        'server_id', 'nome', 'tipo', 'preco_unitario', 'ativo'
    ];
}
