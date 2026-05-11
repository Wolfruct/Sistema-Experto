from flask import Flask, render_template, request, jsonify
from pyswip import Prolog

app = Flask(__name__)

# Iniciar Prolog

prolog = Prolog()
prolog.consult("draft.pl")   # tu archivo .pl



# consulta Prolog

def obtener_sugerencias(picks):

    # convertir lista python -> lista prolog [ashe,lux,garen]
    lista_prolog = "[" + ",".join(picks) + "]"

    # Npick dinámico según cuantos picks llevamos
    npick = max(0, len(picks))

    query = f"pick({lista_prolog}, Recomendacion, {npick})"
    resultado = list(prolog.query(query))
    print(resultado)
    campeones = [str(r["Recomendacion"]) for r in resultado]

    # eliminar duplicados
    campeones = list(set(campeones))
    campeones = [c for c in campeones if c not in picks]

    return campeones



# inicio draft

@app.route("/")
def index():
    global draft_actual
    draft_actual = []   # reiniciar draft al abrir página

    sugerencias = obtener_sugerencias([])  # pick([],R,1)
    print(sugerencias)
    return render_template("index.html", champions=sugerencias)



# Ruta cuando el usuario hace pick

@app.route("/pick", methods=["POST"])
def pick():
    global draft_actual

    campeon = request.json["campeon"]

    # evitar repetir picks
    if campeon not in draft_actual:
        draft_actual.append(campeon)

    sugerencias = obtener_sugerencias(draft_actual)

    return jsonify({
        "draft": draft_actual,
        "sugerencias": sugerencias
    })


# Resetear draft

@app.route("/reset")
def reset():
    global draft_actual
    draft_actual = []
    sugerencias = obtener_sugerencias([])

    return jsonify({
        "draft": draft_actual,
        "sugerencias": sugerencias
    })


if __name__ == "__main__":
    app.run(debug=True)