import 'package:flutter/material.dart';

import '../widgets/custom_textfield.dart';
import '../widgets/register_button.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E5E5),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: 320,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'MiRuta',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Crear cuenta',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 30),

                  const CustomTextField(
                    hintText: 'Nombre Completo',
                    icon: Icons.alternate_email,
                  ),

                  const SizedBox(height: 18),

                  const CustomTextField(
                    hintText: 'Ingresar Carnet de Identidad',
                    icon: Icons.badge_outlined,
                  ),

                  const SizedBox(height: 18),

                  const CustomTextField(
                    hintText: 'Numero de telefono',
                    icon: Icons.phone_outlined,
                  ),

                  const SizedBox(height: 18),

                  const CustomTextField(
                    hintText: 'Correo Electrónico',
                    icon: Icons.email_outlined,
                  ),

                  const SizedBox(height: 18),

                  const CustomTextField(
                    hintText: 'Contraseña',
                    icon: Icons.lock_outline,
                    obscureText: true,
                  ),

                  const SizedBox(height: 30),

                  RegisterButton(
                    text: 'Registrarse',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Registro en proceso...'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
