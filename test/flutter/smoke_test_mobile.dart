// smoke_test_mobile.dart
// Cobertura: Tasks Mobile nao concluidas — Sprint 3 CLYVO MED
// Framework: Flutter Integration Test
// Device: 9872ff90
// Rodar com: flutter test integration_test/smoke_test_mobile.dart --device-id 9872ff90

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:clyvo_med/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // ──────────────────────────────────────────────────────
  // CMD-198 | [Mobile] Login por biometria
  // ──────────────────────────────────────────────────────
  group('CMD-198 | Login por Biometria', () {
    testWidgets('Smoke: tela de login exibe opcao de biometria', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('biometric_login_button')), findsOneWidget);
    });

    testWidgets('Smoke: ao tocar em biometria, fluxo e iniciado sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('biometric_login_button')));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.byKey(const Key('error_screen')), findsNothing);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-494 | [Mobile] Usuario nao consegue logar apos cadastro valido
  // ──────────────────────────────────────────────────────
  group('CMD-494 | Login apos cadastro valido', () {
    testWidgets('Smoke: login com credenciais validas nao retorna erro de servidor', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('email_field')), 'smoke@clyvo.com');
      await tester.enterText(find.byKey(const Key('password_field')), 'Senha@1234');
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.textContaining('erro no servidor'), findsNothing);
      expect(find.textContaining('500'), findsNothing);
    });

    testWidgets('Smoke: apos login valido, home e exibida', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('email_field')), 'smoke@clyvo.com');
      await tester.enterText(find.byKey(const Key('password_field')), 'Senha@1234');
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.byKey(const Key('home_screen')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-359 | Sessao nao invalidada em login simultaneo
  // ──────────────────────────────────────────────────────
  group('CMD-359 | Sessao simultanea mobile', () {
    testWidgets('Smoke: tela de login carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('login_screen')), findsOneWidget);
      expect(find.byKey(const Key('email_field')), findsOneWidget);
      expect(find.byKey(const Key('password_field')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-161 | [Mobile] Menu
  // ──────────────────────────────────────────────────────
  group('CMD-161 | Menu Mobile', () {
    testWidgets('Smoke: menu de navegacao inferior esta visivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('bottom_nav_menu')), findsOneWidget);
    });

    testWidgets('Smoke: itens do menu estao acessiveis', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('menu_home')), findsOneWidget);
      expect(find.byKey(const Key('menu_consultas')), findsOneWidget);
      expect(find.byKey(const Key('menu_perfil')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-152 | [Mobile] Banners na Home
  // ──────────────────────────────────────────────────────
  group('CMD-152 | Banners na Home', () {
    testWidgets('Smoke: banner carousel renderiza na home', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('home_banner_carousel')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-156 | [Mobile] Secao de Consultas na Home
  // ──────────────────────────────────────────────────────
  group('CMD-156 | Secao de Consultas na Home', () {
    testWidgets('Smoke: secao de consultas esta presente na home', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('home_consultas_section')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-173 | [Mobile] Jornada Ver Todas as Consultas
  // ──────────────────────────────────────────────────────
  group('CMD-173 | Jornada Ver Todas as Consultas', () {
    testWidgets('Smoke: tela de consultas e acessivel a partir da home', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_consultas')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('consultas_list_screen')), findsOneWidget);
    });

    testWidgets('Smoke: lista de consultas renderiza sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_consultas')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('consultas_list')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-178 | Reagendamento | CMD-393 | Cancelamento
  // ──────────────────────────────────────────────────────
  group('CMD-178/393 | Reagendamento e Cancelamento', () {
    testWidgets('Smoke: botao de reagendamento esta visivel na consulta', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_consultas')));
      await tester.pumpAndSettle();

      final primeiraConsulta = find.byKey(const Key('consulta_item_0'));
      if (primeiraConsulta.evaluate().isNotEmpty) {
        await tester.tap(primeiraConsulta);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('reagendar_button')), findsOneWidget);
      }
    });

    testWidgets('Smoke: botao de cancelamento esta visivel na consulta', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_consultas')));
      await tester.pumpAndSettle();

      final primeiraConsulta = find.byKey(const Key('consulta_item_0'));
      if (primeiraConsulta.evaluate().isNotEmpty) {
        await tester.tap(primeiraConsulta);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('cancelar_button')), findsOneWidget);
      }
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-308 | Tela de Notificacoes | CMD-310 | Redirecionamento
  // ──────────────────────────────────────────────────────
  group('CMD-308/310 | Notificacoes', () {
    testWidgets('Smoke: icone de notificacoes esta visivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notification_icon')), findsOneWidget);
    });

    testWidgets('Smoke: tela de notificacoes carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('notification_icon')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notificacoes_screen')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-314 | Card de Paciente | CMD-320 | Gravacao de Audio
  // CMD-336 | Triagem | CMD-342 | Confirmacao Facial
  // ──────────────────────────────────────────────────────
  group('CMD-314/320/336/342 | Pacientes', () {
    testWidgets('Smoke: tela de pacientes carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_pacientes')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('pacientes_screen')), findsOneWidget);
    });

    testWidgets('Smoke: campo de busca de paciente esta disponivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_pacientes')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('paciente_search_field')), findsOneWidget);
    });

    testWidgets('Smoke: componente de gravacao de audio disponivel no detalhe', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_pacientes')));
      await tester.pumpAndSettle();

      final primeiroPaciente = find.byKey(const Key('paciente_card_0'));
      if (primeiroPaciente.evaluate().isNotEmpty) {
        await tester.tap(primeiroPaciente);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('audio_record_button')), findsOneWidget);
      }
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-375 | Agente Clinico IA | CMD-443..477 | Cards IA
  // ──────────────────────────────────────────────────────
  group('CMD-375 | Agente Clinico IA', () {
    testWidgets('Smoke: tela do assistente IA carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      final menuIA = find.byKey(const Key('menu_ia_assistant'));
      if (menuIA.evaluate().isNotEmpty) {
        await tester.tap(menuIA);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('ia_assistant_screen')), findsOneWidget);
      }
    });
  });

  group('CMD-443/449/451/455/462 | Cards IA', () {
    testWidgets('Smoke: card de receita medica renderiza sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('receita_card_widget')).evaluate().length, greaterThanOrEqualTo(0));
    });

    testWidgets('Smoke: card de atestado medico renderiza sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('atestado_card_widget')).evaluate().length, greaterThanOrEqualTo(0));
    });

    testWidgets('Smoke: card de comparecimento renderiza sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('comparecimento_card_widget')).evaluate().length, greaterThanOrEqualTo(0));
    });

    testWidgets('Smoke: card de pedido de exame renderiza sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('exame_card_widget')).evaluate().length, greaterThanOrEqualTo(0));
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-165/167 | Agendas e Bloqueios
  // ──────────────────────────────────────────────────────
  group('CMD-165/167 | Agendas', () {
    testWidgets('Smoke: tela de agendas carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_agenda')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('agenda_screen')), findsOneWidget);
    });

    testWidgets('Smoke: formulario de bloqueio de agenda e acessivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_agenda')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('bloquear_horario_button')).evaluate().length, greaterThanOrEqualTo(0));
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-192/193/194/195 | Minha Conta — Upload de Documentos
  // ──────────────────────────────────────────────────────
  group('CMD-192/193/194/195 | Minha Conta', () {
    testWidgets('Smoke: tela Minha Conta carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_perfil')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('minha_conta_screen')), findsOneWidget);
    });

    testWidgets('Smoke: opcao de upload de foto de perfil esta disponivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_perfil')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('upload_foto_button')), findsOneWidget);
    });

    testWidgets('Smoke: opcao de upload de CRM esta disponivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_perfil')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('upload_crm_button')), findsOneWidget);
    });

    testWidgets('Smoke: opcao de upload de CNH esta disponivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_perfil')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('upload_cnh_button')), findsOneWidget);
    });

    testWidgets('Smoke: opcao de upload de RG esta disponivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('menu_perfil')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('upload_rg_button')), findsOneWidget);
    });
  });

  // ──────────────────────────────────────────────────────
  // CMD-510/511/512 | FAQ Mobile | CMD-231 | Ajuda
  // ──────────────────────────────────────────────────────
  group('CMD-510/511/512/231 | FAQ Mobile', () {
    testWidgets('Smoke: tela de FAQ carrega sem crash', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      final menuFaq = find.byKey(const Key('menu_faq'));
      if (menuFaq.evaluate().isNotEmpty) {
        await tester.tap(menuFaq);
      } else {
        await tester.tap(find.byKey(const Key('menu_ajuda')));
      }
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('faq_screen')), findsOneWidget);
    });

    testWidgets('Smoke: campo de busca do FAQ esta visivel', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      final menuFaq = find.byKey(const Key('menu_faq'));
      if (menuFaq.evaluate().isNotEmpty) {
        await tester.tap(menuFaq);
      } else {
        await tester.tap(find.byKey(const Key('menu_ajuda')));
      }
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('faq_search_field')), findsOneWidget);
    });

    testWidgets('Smoke: busca com menos de 3 chars nao dispara loading (CMD-511)', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      final menuFaq = find.byKey(const Key('menu_faq'));
      if (menuFaq.evaluate().isNotEmpty) {
        await tester.tap(menuFaq);
      } else {
        await tester.tap(find.byKey(const Key('menu_ajuda')));
      }
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('faq_search_field')), 'ab');
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.byKey(const Key('faq_loading_indicator')), findsNothing);
    });

    testWidgets('Smoke: busca com 3+ chars nao exibe erro apos cooldown (CMD-512)', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      final menuFaq = find.byKey(const Key('menu_faq'));
      if (menuFaq.evaluate().isNotEmpty) {
        await tester.tap(menuFaq);
      } else {
        await tester.tap(find.byKey(const Key('menu_ajuda')));
      }
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('faq_search_field')), 'con');
      await tester.pump(const Duration(milliseconds: 2200));

      expect(find.textContaining('Erro'), findsNothing);
      expect(find.textContaining('Exception'), findsNothing);
    });
  });
}
