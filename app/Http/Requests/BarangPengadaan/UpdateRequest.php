<?php

namespace App\Http\Requests\BarangPengadaan;

use Illuminate\Foundation\Http\FormRequest;

class UpdateRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'barang_id' => 'required|exists:barangs,id',
            'harga'     => 'required|integer|min:0',
            'jumlah'    => 'required|integer|min:1',
        ];
    }
}
