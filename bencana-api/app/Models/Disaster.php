<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Disaster extends Model
{
    protected $fillable = [
        'jenis_bencana',
        'lokasi',
        'tanggal',
        'deskripsi',
        'status'
    ];
}
