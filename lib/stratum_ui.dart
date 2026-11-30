/// Librería de componentes UI Stratum UI para Flutter.
///
/// Provee componentes personalizables y accesibles construidos con Clean
/// Architecture, principios SOLID y patrones de diseño componibles.
library;

export 'src/components/buttons/buttons.dart'
    show
        BaseButtonStyleStrategy,
        ButtonStyleContext,
        ButtonStyleStrategy,
        DestructiveButtonStrategy,
        GhostButtonStrategy,
        OutlineButtonStrategy,
        PrimaryButtonStrategy,
        SecondaryButtonStrategy,
        StratumButton,
        StratumButtonStyle,
        StratumButtonVariant;
export 'src/core/core.dart'
    show
        StratumColors,
        StratumRadius,
        StratumSize,
        StratumSpacing,
        StratumStatus,
        StratumStyleResolver,
        StratumTheme,
        StratumThemeData,
        StratumTypography;
export 'src/components/dialogs/dialogs.dart'
    show
        BaseDialogStyleStrategy,
        CancelableDialogStrategy,
        CenterDialogStrategy,
        DialogStyleContext,
        DialogStyleStrategy,
        StratumDialog,
        StratumDialogStyle,
        StratumDialogVariant;
export 'src/components/text_fields/text_fields.dart'
    show
        BaseTextFieldStyleStrategy,
        OutlinedTextFieldStrategy,
        SearchTextFieldStrategy,
        StratumTextField,
        StratumTextFieldStyle,
        StratumTextFieldVariant,
        TextFieldStyleContext,
        TextFieldStyleStrategy;
