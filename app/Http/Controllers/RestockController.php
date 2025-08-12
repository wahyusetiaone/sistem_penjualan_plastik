<?php

namespace App\Http\Controllers;

use App\Models\Produk;
use App\Models\Restock;
use Illuminate\Http\Request;

class RestockController extends Controller
{
    public function index()
    {
        $restocks = Restock::with('produk')->latest()->paginate(10);
        return view('admin.restock.index', compact('restocks'));
    }

    public function create()
    {
        $produks = Produk::all();
        return view('admin.restock.create', compact('produks'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'produk_id' => 'required|exists:produk,id_produk',
            'jumlah' => 'required|integer|min:1',
            'keterangan' => 'nullable|string',
        ]);

        $produk = Produk::findOrFail($request->produk_id);
        $produk->increment('stok', $request->jumlah);

        Restock::create([
            'produk_id' => $request->produk_id,
            'jumlah' => $request->jumlah,
            'keterangan' => $request->keterangan,
        ]);

        return redirect()->route('restock.index')->with('success', 'Stok produk berhasil ditambahkan!');
    }
}

