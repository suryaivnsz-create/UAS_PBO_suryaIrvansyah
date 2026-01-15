<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Disaster;

class DisasterController extends Controller
{
     public function index() {
        return response()->json(Disaster::all());
    }

    public function store(Request $request) {
        $data = Disaster::create($request->all());
        return response()->json($data, 201);
    }

    public function show($id) {
        return Disaster::findOrFail($id);
    }

    public function update(Request $request, $id) {
        $data = Disaster::findOrFail($id);
        $data->update($request->all());
        return response()->json($data);
    }

    public function destroy($id) {
        Disaster::destroy($id);
        return response()->json(['message' => 'Data dihapus']);
    }
}
