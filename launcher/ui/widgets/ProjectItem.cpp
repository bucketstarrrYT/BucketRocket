#include "ProjectItem.h"

#include "Common.h"

#include <QColor>
#include <QFontMetrics>
#include <QPainter>
#include <QPen>
#include <QStyle>

#include <algorithm>

ProjectItemDelegate::ProjectItemDelegate(QWidget* parent)
    : QStyledItemDelegate(parent)
{
}

void ProjectItemDelegate::paint(QPainter* painter,
                                const QStyleOptionViewItem& option,
                                const QModelIndex& index) const
{
    painter->save();
    painter->setRenderHint(QPainter::Antialiasing, true);

    const QRect card = option.rect.adjusted(5, 3, -5, -3);
    const bool focused = option.state & QStyle::State_Selected;
    const bool hovered = option.state & QStyle::State_MouseOver;
    const bool alreadyAdded = index.data(UserDataTypes::SELECTED).toBool();

    const QColor fill = focused   ? QColor("#28213f")
                        : hovered ? QColor("#1d2435")
                                  : QColor("#151c2a");
    const QColor border = focused ? QColor("#9270e2")
                          : hovered ? QColor("#54466f")
                                    : QColor("#2b354a");

    painter->setPen(QPen(border, focused ? 1.5 : 1.0));
    painter->setBrush(fill);
    painter->drawRoundedRect(card, 12, 12);

    const QRect iconTile(card.left() + 12, card.center().y() - 28, 56, 56);
    painter->setPen(QPen(QColor("#3c3653"), 1));
    painter->setBrush(QColor("#25223a"));
    painter->drawRoundedRect(iconTile, 11, 11);
    if (!option.icon.isNull())
    {
        option.icon.paint(painter, iconTile.adjusted(4, 4, -4, -4),
                          Qt::AlignCenter);
    }

    const int textLeft = iconTile.right() + 14;
    const int badgeWidth = alreadyAdded ? 72 : 0;
    const int textRight = card.right() - 14 - badgeWidth;
    const int textWidth = std::max(80, textRight - textLeft);

    const QString title = index.data(UserDataTypes::TITLE).toString();
    QFont titleFont = option.font;
    titleFont.setBold(true);
    titleFont.setPointSize(std::max(10, titleFont.pointSize() + 1));
    painter->setFont(titleFont);
    painter->setPen(QColor("#f5f2ff"));
    const QFontMetrics titleMetrics(titleFont);
    const QRect titleRect(textLeft, card.top() + 9, textWidth,
                          titleMetrics.height() + 2);
    painter->drawText(titleRect, Qt::AlignLeft | Qt::AlignVCenter,
                      titleMetrics.elidedText(title, Qt::ElideRight, textWidth));

    const QString provider = index.data(UserDataTypes::PROVIDER).toString();
    const QString authors = index.data(UserDataTypes::AUTHOR).toString();
    QString byline = provider;
    if (!authors.isEmpty() && authors != QStringLiteral("Community project"))
    {
        byline += QStringLiteral("  ·  by ") + authors;
    }
    else if (!authors.isEmpty())
    {
        byline += QStringLiteral("  ·  ") + authors;
    }

    QFont metaFont = option.font;
    metaFont.setPointSize(std::max(8, metaFont.pointSize() - 1));
    painter->setFont(metaFont);
    painter->setPen(QColor("#b39de5"));
    const int metaY = titleRect.bottom() + 1;
    const QFontMetrics metaMetrics(metaFont);
    const QRect metaRect(textLeft, metaY, textWidth, metaMetrics.height() + 1);
    painter->drawText(metaRect, Qt::AlignLeft | Qt::AlignVCenter,
                      metaMetrics.elidedText(byline, Qt::ElideRight, textWidth));

    QFont descriptionFont = option.font;
    descriptionFont.setPointSize(std::max(8, descriptionFont.pointSize() - 1));
    painter->setFont(descriptionFont);
    painter->setPen(QColor("#a6adbf"));
    const QFontMetrics descriptionMetrics(descriptionFont);
    const QString description =
        index.data(UserDataTypes::DESCRIPTION).toString().simplified();
    const QRect descriptionRect(
        textLeft, metaRect.bottom() + 1, textWidth,
        descriptionMetrics.height() + 2);
    painter->drawText(
        descriptionRect, Qt::AlignLeft | Qt::AlignVCenter,
        descriptionMetrics.elidedText(description, Qt::ElideRight, textWidth));

    if (alreadyAdded)
    {
        const QRect badgeRect(card.right() - 80, card.top() + 12, 66, 22);
        painter->setPen(QPen(QColor("#66518d"), 1));
        painter->setBrush(QColor("#30264a"));
        painter->drawRoundedRect(badgeRect, 8, 8);
        QFont badgeFont = option.font;
        badgeFont.setPointSize(7);
        badgeFont.setBold(true);
        painter->setFont(badgeFont);
        painter->setPen(QColor("#d9cbff"));
        painter->drawText(badgeRect, Qt::AlignCenter, QObject::tr("ADDED"));
    }

    painter->restore();
}

QSize ProjectItemDelegate::sizeHint(const QStyleOptionViewItem& option,
                                    const QModelIndex& index) const
{
    Q_UNUSED(option);
    Q_UNUSED(index);
    return QSize(0, 100);
}

#include "moc_ProjectItem.cpp"
