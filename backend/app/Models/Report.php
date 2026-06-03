<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Report extends Model
{
    protected $fillable = [
        'server_id', 'vendedor_id', 'data', 'dinheiro_mao', 'tpa', 'total_caixa', 'total_vendas'
    ];

    public function items()
    {
        return $this->hasMany(ReportItem::class);
    }
}
