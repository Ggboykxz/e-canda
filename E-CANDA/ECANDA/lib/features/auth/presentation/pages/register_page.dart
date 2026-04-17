import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/user_entity.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  UserRole _role = UserRole.client;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer un compte')),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is AuthSuccess) {
            context.go('/verify-email');
          }
        },
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _firstNameController,
                  decoration: const InputDecoration(labelText: 'Prénom'),
                  validator: Validators.required,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _lastNameController,
                  decoration: const InputDecoration(labelText: 'Nom'),
                  validator: Validators.required,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: Validators.email,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Mot de passe'),
                  obscureText: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: 'Téléphone (facultatif)'),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 24),
                Text('Je suis un:', style: Theme.of(context).textTheme.titleMedium),
                RadioListTile<UserRole>(
                  title: const Text('Client'),
                  subtitle: const Text('Je veux acheter des produits'),
                  value: UserRole.client,
                  groupValue: _role,
                  onChanged: (value) => setState(() => _role = value!),
                ),
                RadioListTile<UserRole>(
                  title: const Text('Vendeur'),
                  subtitle: const Text('Je veux vendre des produits'),
                  value: UserRole.vendor,
                  groupValue: _role,
                  onChanged: (value) => setState(() => _role = value!),
                ),
                RadioListTile<UserRole>(
                  title: const Text('Livreur'),
                  subtitle: const Text('Je suis disponible pour les livraisons'),
                  value: UserRole.delivery,
                  groupValue: _role,
                  onChanged: (value) => setState(() => _role = value!),
                ),
                const SizedBox(height: 24),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: state is AuthLoading ? null : _submit,
                      child: state is AuthLoading
                          ? const CircularProgressIndicator()
                          : const Text('S\'inscrire'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            SignUpEvent(
              email: _emailController.text,
              password: _passwordController.text,
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              phone: _phoneController.text.isNotEmpty ? _phoneController.text : null,
              role: _role,
            ),
          );
    }
  }
}

class SignUpEvent {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String? phone;
  final UserRole role;

  SignUpEvent({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    this.phone,
    required this.role,
  });
}