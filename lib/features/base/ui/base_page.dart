import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test01_month05/features/base/domain/bloc/base_bloc.dart';

class BasePage extends StatefulWidget {
  const BasePage({super.key});

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {
  @override
  void initState() {
    super.initState();
    // Запускаем загрузку данных
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BaseBloc>().add(const GetBaseEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Base List')),
      body: BlocBuilder<BaseBloc, BaseState>(
        builder: (context, state) {
          if (state is BaseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BaseLoaded) {
            final list = state.base;
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final base = list[index];
                return ListTile(
                  title: Text(base.name),
                  subtitle: Text(base.email),
                  trailing: Text(base.city),
                );
              },
            );
          } else if (state is BaseError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
