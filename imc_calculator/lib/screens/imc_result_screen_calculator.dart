import 'package:flutter/material.dart';
import 'package:imc_calculator/core/Text_styles.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/layout_decoration.dart';

class ImcResultScreenCalculator extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreenCalculator({super.key, required this.height, required this.weight});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: AppColors.background, 
      appBar: toolbarResult(),
      body: bodyResult(context),
    );
  }

  Padding bodyResult(BuildContext context) {
    double fixedHeight = height/100;
    double imcResult = weight/(fixedHeight * fixedHeight);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text("Tu resultado ", style: TextStyles.fontHeight),
          Expanded(child: Padding(
            padding: const EdgeInsets.only(top: 32, bottom: 32, left: 16, right: 16),
            child: Container(width: double.infinity, decoration: LayoutDecoration.decoration, 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(getTitleByImc(imcResult), style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: getColorbyImc(imcResult),
                )),
                Text(imcResult.toStringAsFixed(2), style: TextStyle(
                  fontSize: 76,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                )),
                Text(getDescriptionByImc(imcResult), style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                  
                ),
                textAlign: TextAlign.center,
                )
              ],
            )),
          )),
        SizedBox(
          height: 60,
          width: double.infinity,
          child: ElevatedButton(onPressed: () {
            Navigator.pop(context);
          },
           style: LayoutDecoration.button,
          child: Text("Finalizar", style: TextStyles.bodyText),
           ),
        )

        ],
        
        
      ),
      
    );
  }

  AppBar toolbarResult() {
    return AppBar(
      centerTitle: true,
      title: Text("Resultado"),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    );
  }
  
  Color getColorbyImc(double imcResult) {
    return switch(imcResult) { 
      < 18.5 => Colors.blue,
      < 24.9 => Colors.green,
      < 29.9 => Colors.orange,
      _ => Colors.red
      
    };  
  }

 String getTitleByImc(double imcResult) {
  return switch(imcResult) { 
      < 18.5 => "iMC BAJO",
      < 24.9 => "iMC NORMAL",
      < 29.9 => "SOBRE PESO",
      _ => "Obesidad"
      
    };  
 }
 String getDescriptionByImc(double imcResult) {
  return switch(imcResult) { 
      < 18.5 => "Tu peso esta debajo de lo recomendado.",
      < 24.9 => "Tu peso esta en el rango recomendado.",
      < 29.9 => "Tu peso esta por encima del recomendado, cuida de tu alimentación.",
      _ => "Tienes obesidad, consulta a un especialista."
      
    };  
 }
}