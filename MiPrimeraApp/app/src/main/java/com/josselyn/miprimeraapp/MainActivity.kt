
package com.josselyn.miprimeraapp

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

val RosaFondo = Color(0xFFFFF0F5)
val RosaClaro = Color(0xFFF8BBD0)
val RosaIntenso = Color(0xFFEC407A)
val RosaOscuro = Color(0xFFAD1457)

class MainActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        setContent {
            MaterialTheme(
                colorScheme = lightColorScheme(
                    primary = RosaIntenso,
                    onPrimary = Color.White,
                    secondary = RosaClaro,
                    background = RosaFondo,
                    surface = Color.White
                )
            ) {
                MiAplicacion()
            }
        }
    }
}

@Composable
fun MiAplicacion() {

    var pantalla by remember { mutableStateOf(1) }

    if (pantalla == 1) {
        PantallaPrincipal(
            cambiarPantalla = { pantalla = 2 }
        )
    } else {
        SegundaPantalla(
            regresar = { pantalla = 1 }
        )
    }
}

@Composable
fun PantallaPrincipal(cambiarPantalla: () -> Unit) {

    var nombre by remember { mutableStateOf("") }
    var mensaje by remember { mutableStateOf("") }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(RosaFondo)
            .safeDrawingPadding()
            .padding(24.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.Center
    ) {

        Text(
            text = "Mi primera app",
            fontSize = 30.sp,
            fontWeight = FontWeight.Bold,
            color = RosaOscuro
        )

        Spacer(modifier = Modifier.height(20.dp))

        Box(
            modifier = Modifier
                .size(120.dp)
                .background(RosaClaro, CircleShape),
            contentAlignment = Alignment.Center
        ) {
            Image(
                painter = painterResource(R.drawable.ic_launcher_foreground),
                contentDescription = "Imagen de Android",
                modifier = Modifier.size(85.dp)
            )
        }

        Spacer(modifier = Modifier.height(20.dp))

        Text(
            text = "Josselyn Mabel Reyes Parrales",
            fontSize = 22.sp,
            fontWeight = FontWeight.Bold,
            textAlign = TextAlign.Center,
            color = RosaOscuro
        )

        Text(
            text = "Desarrollo de Aplicaciones Móviles",
            fontSize = 14.sp,
            textAlign = TextAlign.Center,
            color = RosaOscuro
        )

        Spacer(modifier = Modifier.height(24.dp))

        OutlinedTextField(
            value = nombre,
            onValueChange = { nombre = it },
            label = { Text("Escribe tu nombre") },
            singleLine = true,
            shape = RoundedCornerShape(16.dp),
            colors = OutlinedTextFieldDefaults.colors(
                focusedBorderColor = RosaIntenso,
                unfocusedBorderColor = RosaClaro,
                focusedContainerColor = Color.White,
                unfocusedContainerColor = Color.White
            ),
            modifier = Modifier.fillMaxWidth()
        )

        Spacer(modifier = Modifier.height(16.dp))

        Button(
            onClick = {
                if (nombre.isBlank()) {
                    mensaje = "Por favor, escribe tu nombre"
                } else {
                    mensaje = "¡Hola, $nombre! Bienvenido"
                }
            },
            colors = ButtonDefaults.buttonColors(
                containerColor = RosaIntenso,
                contentColor = Color.White
            ),
            shape = RoundedCornerShape(24.dp),
            modifier = Modifier
                .fillMaxWidth()
                .height(50.dp)
        ) {
            Text("Saludar", fontSize = 16.sp)
        }

        Spacer(modifier = Modifier.height(12.dp))

        Text(
            text = mensaje,
            fontSize = 16.sp,
            color = RosaOscuro,
            textAlign = TextAlign.Center
        )

        Spacer(modifier = Modifier.height(16.dp))

        Button(
            onClick = cambiarPantalla,
            colors = ButtonDefaults.buttonColors(
                containerColor = RosaClaro,
                contentColor = RosaOscuro
            ),
            shape = RoundedCornerShape(24.dp),
            modifier = Modifier
                .fillMaxWidth()
                .height(50.dp)
        ) {
            Text("Ir a segunda pantalla")
        }
    }
}

@Composable
fun SegundaPantalla(regresar: () -> Unit) {

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(RosaFondo)
            .safeDrawingPadding()
            .padding(24.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.Center
    ) {

        Text(
            text = "♥",
            fontSize = 80.sp,
            color = RosaIntenso
        )

        Spacer(modifier = Modifier.height(16.dp))

        Text(
            text = "Segunda pantalla",
            fontSize = 28.sp,
            fontWeight = FontWeight.Bold,
            color = RosaOscuro
        )

        Spacer(modifier = Modifier.height(20.dp))

        Text(
            text = "Desarrollo de Aplicaciones Móviles",
            fontSize = 20.sp,
            color = RosaOscuro,
            textAlign = TextAlign.Center
        )

        Spacer(modifier = Modifier.height(12.dp))

        Text(
            text = "Taller 01 - Android nativo",
            fontSize = 16.sp,
            color = RosaOscuro
        )

        Spacer(modifier = Modifier.height(30.dp))

        Button(
            onClick = regresar,
            colors = ButtonDefaults.buttonColors(
                containerColor = RosaIntenso,
                contentColor = Color.White
            ),
            shape = RoundedCornerShape(24.dp),
            modifier = Modifier
                .fillMaxWidth()
                .height(50.dp)
        ) {
            Text("Regresar", fontSize = 16.sp)
        }
    }
}
