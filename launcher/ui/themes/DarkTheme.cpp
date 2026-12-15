#include "DarkTheme.h"

#include <QObject>

QString DarkTheme::id()
{
    return "dark";
}

QString DarkTheme::name()
{
    return QObject::tr("Dark");
}

bool DarkTheme::hasColorScheme()
{
    return true;
}

QPalette DarkTheme::colorScheme()
{
    QPalette darkPalette;
    darkPalette.setColor(QPalette::Window, QColor("#0b0e15"));
    darkPalette.setColor(QPalette::WindowText, QColor("#eceaf8"));
    darkPalette.setColor(QPalette::Base, QColor("#101521"));
    darkPalette.setColor(QPalette::AlternateBase, QColor("#171d2c"));
    darkPalette.setColor(QPalette::ToolTipBase, QColor("#1a1d2b"));
    darkPalette.setColor(QPalette::ToolTipText, QColor("#f4f1ff"));
    darkPalette.setColor(QPalette::Text, QColor("#eceaf8"));
    darkPalette.setColor(QPalette::Button, QColor("#171d2c"));
    darkPalette.setColor(QPalette::ButtonText, QColor("#eceaf8"));
    darkPalette.setColor(QPalette::BrightText, QColor("#ff6b8a"));
    darkPalette.setColor(QPalette::Link, QColor("#b69aff"));
    darkPalette.setColor(QPalette::Highlight, QColor("#8b5cf6"));
    darkPalette.setColor(QPalette::HighlightedText, QColor("#ffffff"));
    darkPalette.setColor(QPalette::PlaceholderText, QColor("#77788f"));
    return fadeInactive(darkPalette, fadeAmount(), fadeColor());
}

double DarkTheme::fadeAmount()
{
    return 0.5;
}

QColor DarkTheme::fadeColor()
{
    return QColor(49, 49, 49);
}

bool DarkTheme::hasStyleSheet()
{
    return true;
}

QString DarkTheme::appStyleSheet()
{
    return R"QSS(
        QToolTip {
            color: #f4f1ff;
            background-color: #1a1d2b;
            border: 1px solid #50416f;
            border-radius: 6px;
            padding: 5px 7px;
        }
        QDialog, QMessageBox { background: #0f1420; color: #eceaf8; }
        QGroupBox {
            color: #d9d5ed;
            background: #141a28;
            border: 1px solid #2b3145;
            border-radius: 10px;
            margin-top: 12px;
            padding: 12px 9px 9px 9px;
            font-weight: 600;
        }
        QGroupBox::title { subcontrol-origin: margin; left: 10px; padding: 0 5px; }
        QLineEdit, QTextEdit, QPlainTextEdit, QSpinBox, QDoubleSpinBox, QComboBox {
            color: #f0eefb;
            background: #101521;
            border: 1px solid #30374d;
            border-radius: 7px;
            padding: 6px 8px;
            selection-background-color: #7853d8;
        }
        QLineEdit:focus, QTextEdit:focus, QPlainTextEdit:focus,
        QSpinBox:focus, QDoubleSpinBox:focus, QComboBox:focus {
            border: 1px solid #8b6be8;
        }
        QPushButton {
            color: #e9e6f7;
            background: #1b2232;
            border: 1px solid #343c55;
            border-radius: 7px;
            padding: 7px 12px;
        }
        QPushButton:hover { background: #282b43; border-color: #69539b; }
        QPushButton:pressed { background: #30234c; }
        QPushButton:disabled { color: #6e7083; background: #171c28; border-color: #272d3d; }
        QTabWidget::pane { border: 1px solid #2b3145; border-radius: 8px; top: -1px; }
        QTabBar::tab {
            color: #a9a7bd;
            background: #141a28;
            border: 1px solid #2b3145;
            padding: 8px 13px;
            margin-right: 3px;
            border-top-left-radius: 7px;
            border-top-right-radius: 7px;
        }
        QTabBar::tab:selected { color: #ffffff; background: #30234c; border-color: #5a438b; }
        QCheckBox, QRadioButton { color: #d5d2e6; spacing: 7px; }
        QCheckBox::indicator, QRadioButton::indicator { width: 15px; height: 15px; }
        QScrollBar:vertical { background: transparent; width: 10px; margin: 2px; }
        QScrollBar::handle:vertical { background: #39334f; border-radius: 4px; min-height: 28px; }
        QScrollBar::handle:vertical:hover { background: #66518e; }
        QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical { height: 0; }
        QScrollBar::add-page:vertical, QScrollBar::sub-page:vertical { background: transparent; }
    )QSS";
}
