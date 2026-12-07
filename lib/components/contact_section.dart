import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/data.dart';

class ContactSection extends StatelessComponent {
  const ContactSection({super.key});

  @override
  Component build(BuildContext context) {
    final email = PersonalInfo.email;
    final at = email.indexOf('@');

    return section(
      id: 'contact',
      classes: 'sec contact',
      attributes: {'aria-labelledby': 'h-contact'},
      [
        div(classes: 'grid', [
          header(classes: 'sec-head', [
            p(classes: 'mono sec-no', [Component.text('04')]),
            h2(id: 'h-contact', classes: 'sec-title', [Component.text('Contact')]),
          ]),
          div(classes: 'contact-main', [
            p(classes: 'contact-lede', [Component.text('Have something to build? Write to me.')]),
            p(classes: 'mail', [
              a(href: 'mailto:$email', [
                Component.text(email.substring(0, at)),
                const wbr(),
                Component.text(email.substring(at)),
              ]),
            ]),
            div(classes: 'mail-actions', [
              button(
                [Component.text('Copy address')],
                classes: 'btn btn-oncream',
                id: 'copy',
                type: ButtonType.button,
              ),
              span(classes: 'mono copy-status', attributes: {'role': 'status', 'aria-live': 'polite'}, []),
            ]),
            ul(classes: 'contact-links', [
              li([
                a(href: PersonalInfo.github, attributes: {'rel': 'noopener'}, [Component.text('GitHub')]),
              ]),
              li([
                a(href: PersonalInfo.linkedin, attributes: {'rel': 'noopener'}, [Component.text('LinkedIn')]),
              ]),
            ]),
          ]),
          form(
            [
              p(classes: 'mono form-h', [Component.text('Or send a message')]),
              input(type: InputType.hidden, name: '_captcha', value: 'false'),
              input(type: InputType.hidden, name: '_subject', value: 'Portfolio message for Zeus Cajurao'),
              div(classes: 'field', [
                label(htmlFor: 'f-name', [Component.text('Name')]),
                input(
                  id: 'f-name',
                  name: 'name',
                  type: InputType.text,
                  attributes: {'autocomplete': 'name', 'required': ''},
                ),
              ]),
              div(classes: 'field', [
                label(htmlFor: 'f-email', [Component.text('Email')]),
                input(
                  id: 'f-email',
                  name: 'email',
                  type: InputType.email,
                  attributes: {'autocomplete': 'email', 'required': ''},
                ),
              ]),
              div(classes: 'field', [
                label(htmlFor: 'f-msg', [Component.text('Message')]),
                textarea(
                  [],
                  id: 'f-msg',
                  name: 'message',
                  rows: 5,
                  required: true,
                ),
              ]),
              p(id: 'form-err', classes: 'err form-err', attributes: {'role': 'alert', 'hidden': ''}, []),
              button(
                [
                  Component.text('Send message '),
                  span(attributes: {'aria-hidden': 'true'}, [Component.text('→')]),
                ],
                classes: 'btn btn-oncream-solid',
                type: ButtonType.submit,
              ),
            ],
            id: 'contact-form',
            classes: 'form',
            action: PersonalInfo.formEndpoint,
            method: FormMethod.post,
            noValidate: true,
          ),
        ]),
      ],
    );
  }
}
