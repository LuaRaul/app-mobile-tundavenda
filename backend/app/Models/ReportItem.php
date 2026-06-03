<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ReportItem extends Model
{
    protected $fillable = [
        'server_id', 'report_id', 'produto_id', 'entrada', 'resto', 'saida', 'valor_vendido', 'lucro'
    ];

    public function report()
    {
        return $this->belongsTo(Report::class);
    }
}
