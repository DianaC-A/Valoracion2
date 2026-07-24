<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Servicio extends Model
{
    use HasFactory;

    // Permitir asignación masiva
    protected $fillable = [
        'nombre', 'descripcion', 'precio', 'duracion_estimada', 'estado', 'user_id'
    ];

    // Relación: Un Servicio pertenece a un Usuario
    public function user()
    {
        return $this->belongsTo(User::class);
    }
}