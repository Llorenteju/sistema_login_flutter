import 'package:flutter/material.dart';
import '../dados_mock.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController confirmaSenhaController = TextEditingController();

  bool esconderSenha = true;
  bool esconderConfirmaSenha = true;

  void mostrarMensagem(String mensagem){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem))
    );
  }
  void cadastrar(){
      String nome = nomeController.text.trim();
      String email = emailController.text.trim();
      String senha = senhaController.text;
      String confirmaSenha = confirmaSenhaController.text;

      if(nome.isEmpty || email.isEmpty || senha.isEmpty || confirmaSenha.isEmpty){
        mostrarMensagem("Preencha todos os campos.");
        return;
      }
       if(!email.contains('@')){
        mostrarMensagem('Digite um e-mail válido');
        return;
       }

       if(senha.length < 4){
        mostrarMensagem('A senha deve possuir pelo menos'+'4caracteres');
       }

       if(senha!= confirmaSenha){
        mostrarMensagem('As senhas não são iguais.');
        return;
       }
       bool emailExiste = false;

      for(var usuario in usuarios){
        if(usuario['email']== email){
        emailExiste = true;
        break;
      }
  }
  if (emailExiste){
    mostrarMensagem('Já existe um usuário com esse e-mail');
    return;
  }

  usuarios.add(
    {
    'nome': nome,
    'email': email,
    'senha': senha
  }
  );
  mostrarMensagem('Usuário cadastrado com sucesso');
  Navigator.pop(context);
  }
@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar Usuário'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.person_add, size: 90),

            const SizedBox(height: 15),

            const Text(
              'Criar Conta',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nomeController,
              decoration: InputDecoration(
                labelText: 'Nome',
                hintText: 'Digite seu nome',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'E-mail',
                hintText: 'Digite seu e-mail',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: senhaController,
              obscureText: esconderSenha,
              decoration: InputDecoration(
                labelText: 'Senha',
                hintText: 'Digite sua senha',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      esconderSenha = !esconderSenha;
                    });
                  },
                  icon: Icon(
                    esconderSenha ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: confirmaSenhaController,
              obscureText: esconderConfirmaSenha,
              decoration: InputDecoration(
                labelText: 'Confirma senha',
                hintText: 'Digite sua senha',
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      esconderSenha = !esconderSenha;
                    });
                  },
                  icon: Icon(
                    esconderSenha ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),


            const SizedBox (height: 25,),

            ElevatedButton.icon(
              onPressed: cadastrar,
              icon: const Icon(Icons.person_add),
              label: const Text('Cadastrar'),
            ),

            const SizedBox(height: 10,),

            OutlinedButton(
              onPressed:(){
                Navigator.pop(context);
              },
              child: Text(
                'Voltar para o Login'
              )
            )
          ],
        ),
      ),
    );
  }
}


