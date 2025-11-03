import 'package:bytebank/components/Edit.dart';
import 'package:bytebank/models/Transfer.dart';
import 'package:flutter/material.dart';

const _tittleAppBar = 'Criando Transferência';

const _rotuleValueField = 'Valor';
const _tipFieldValue = '0.00';

const _rotuleNumberAccountField = 'Número da conta';
const _tipAccountNumberField = '0000';

const _textConfirmField = 'Confirmar';

class FormTransfer extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return FormTransferState();
  }
}

class FormTransferState extends State<FormTransfer> {
  final TextEditingController _controllerAccountNumberField =
      TextEditingController();
  final TextEditingController _controllerValueField = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(_tittleAppBar),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Edit(
                controlador: _controllerAccountNumberField,
                dica: _tipAccountNumberField,
                rotulo: _rotuleNumberAccountField,
              ),
              Edit(
                dica: _tipFieldValue,
                controlador: _controllerValueField,
                rotulo: _rotuleValueField,
                icone: Icons.monetization_on,
              ),
              RaisedButton(
                child: Text(_textConfirmField),
                onPressed: () => _createTransfer(context),
              ),
            ],
          ),
        ));
  }

  void _createTransfer(BuildContext context) {
    final int numeroConta = int.tryParse(_controllerAccountNumberField.text);
    final double valor = double.tryParse(_controllerValueField.text);
    if (numeroConta != null && valor != null) {
      final Transfer transferCriada = Transfer(valor, numeroConta);
      Navigator.pop(context, transferCriada);
    }
  }
}
