import 'package:flutter/material.dart';
import 'Widgets/custom_button.dart';


class LoginPage extends StatefulWidget {
	const LoginPage({super.key});

	@override
	State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
	final TextEditingController _emailController = TextEditingController();
	final TextEditingController _passwordController = TextEditingController();

	void _loginWithEmail() {
		// Replace screen
		Navigator.pushReplacementNamed(context, '/home');
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Container(
				width: double.infinity,
				padding: const EdgeInsets.all(24.0),
				child: Column(
					mainAxisAlignment: MainAxisAlignment.center,
					crossAxisAlignment: CrossAxisAlignment.center,
					children: [
						const Text(
							'Aarogya Login',
							style: TextStyle(
								fontSize: 32,
								fontWeight: FontWeight.bold,
							),
						),
						const SizedBox(height: 40),

						// Email Input
						TextField(
							controller: _emailController,
							decoration: const InputDecoration(
								border: OutlineInputBorder(),
								labelText: 'Email',
							),
						),
						const SizedBox(height: 20),

						// Password Input
						TextField(
							controller: _passwordController,
							obscureText: true,
							decoration: const InputDecoration(
								border: OutlineInputBorder(),
								labelText: 'Password',
							),
						),
						const SizedBox(height: 30),

						// Login Button
						CustomButton(
							text: "Login",
							onPressed: _loginWithEmail,
						),

						const SizedBox(height: 20),
					],
				),
			),
		);
	}
}
