//
//  Models.swift
//  MeshExpressive
//
//  Модели данных и демонстрационный набор (порт data/model/MeshModels.kt).
//

import Foundation
import SwiftUI

// MARK: - Профиль

struct StudentProfile {
    var fullName: String
    var shortName: String
    var className: String
    var school: String
    var city: String
    var email: String
    var birthDate: String
    var studentId: String

    var initials: String {
        let parts = shortName.split(separator: " ")
        let first = parts.first?.first.map(String.init) ?? "У"
        let last = parts.count > 1 ? (parts.last?.first.map(String.init) ?? "") : ""
        return (first + last).uppercased()
    }
}

// MARK: - Оценки

struct Subject: Identifiable, Hashable {
    let id: String
    let name: String
    let teacher: String
    let average: Double
    let marks: [Int]
    var icon: String = "book.closed.fill"
    var tintIndex: Int = 0

    var averageText: String {
        String(format: "%.2f", average).replacingOccurrences(of: ".", with: ",")
    }
}

struct Mark: Identifiable, Hashable {
    let id: String
    let subject: String
    let value: Int
    let date: String
    let weight: String
    let comment: String
    var isExam: Bool = false
}

// MARK: - Расписание

struct Lesson: Identifiable, Hashable {
    let id: String
    let number: Int
    let subject: String
    let startTime: String
    let endTime: String
    let room: String
    let teacher: String
    var isCancelled: Bool = false
    var isReplaced: Bool = false
    var replacement: String? = nil
    var isExtra: Bool = false
    var homework: String? = nil
    var tintIndex: Int = 0
    var grade: String? = nil
}

struct ScheduleDay: Identifiable, Hashable {
    let id: String
    let date: Date
    let title: String
    let lessons: [Lesson]
    var isHoliday: Bool = false
    var holidayName: String? = nil
}

// MARK: - Домашние задания

struct Homework: Identifiable, Hashable {
    let id: String
    let subject: String
    let title: String
    let description: String
    let dueDate: String
    let teacher: String
    var isDone: Bool = false
    var attachments: [String] = []
    var isUrgent: Bool = false
    var tintIndex: Int = 0
}

// MARK: - Питание и Москвёнок

struct MealTransaction: Identifiable, Hashable {
    let id: String
    let date: String
    let title: String
    let amount: Double
    var icon: String = "fork.knife"
}

struct MealDay: Identifiable, Hashable {
    let id: String
    let date: String
    let breakfast: String
    let lunch: String
    var isPaid: Bool = true
}

// MARK: - Посещаемость

struct AttendanceRecord: Identifiable, Hashable {
    let id: String
    let date: String
    let subject: String
    let status: String
    var reason: String = ""
    var isAbsent: Bool = false
}

// MARK: - Класс, кружки, навыки

struct Classmate: Identifiable, Hashable {
    let id: String
    let name: String
    let isOnline: Bool
    var status: String = ""
    var tintIndex: Int = 0
}

struct Club: Identifiable, Hashable {
    let id: String
    let name: String
    let category: String
    let schedule: String
    let place: String
    var isEnrolled: Bool = false
    var icon: String = "figure.run"
}

struct SoftSkill: Identifiable, Hashable {
    let id: String
    let name: String
    let value: Double
    let level: String
    let comment: String
    var icon: String = "sparkles"
}

// MARK: - Тетрадь, события, портфолио

struct WorkbookEntry: Identifiable, Hashable {
    let id: String
    let subject: String
    let task: String
    let date: String
    var status: String = "Проверено"
    var score: String = "5"
}

struct EventItem: Identifiable, Hashable {
    let id: String
    let title: String
    let date: String
    let time: String
    let place: String
    let category: String
    let description: String
    var icon: String = "calendar"
    var tintIndex: Int = 0
}

struct Achievement: Identifiable, Hashable {
    let id: String
    let title: String
    let year: String
    let category: String
    let result: String
    var icon: String = "medal.fill"
}

struct GiftItem: Identifiable, Hashable {
    let id: String
    let title: String
    let cost: Int
    let description: String
    let icon: String
    var canAfford: Bool = false
}

struct RatingRow: Identifiable, Hashable {
    let id: String
    let place: Int
    let name: String
    let score: Double
    var isMe: Bool = false
}

// MARK: - Демо-данные

enum DemoData {
    static let profile = StudentProfile(
        fullName: "Иванов Александр Дмитриевич",
        shortName: "Александр Иванов",
        className: "9 «Б»",
        school: "ГБОУ Школа № 1234",
        city: "Москва",
        email: "a.ivanov@school1234.ru",
        birthDate: "12 марта 2011",
        studentId: "МЭШ-0094-2211"
    )

    static let gpa: Double = 4.62
    static let totalMarks: Int = 148
    static let doneHomework: Int = 23
    static let totalHomework: Int = 26
    static let attendanceRate: Double = 0.97

    static let subjects: [Subject] = [
        Subject(id: "alg", name: "Алгебра", teacher: "Петрова Н. С.", average: 4.75,
                marks: [5, 5, 4, 5, 5, 4], icon: "function", tintIndex: 0),
        Subject(id: "rus", name: "Русский язык", teacher: "Смирнова Е. А.", average: 4.50,
                marks: [5, 4, 4, 5, 5], icon: "textformat.abc", tintIndex: 1),
        Subject(id: "lit", name: "Литература", teacher: "Смирнова Е. А.", average: 4.67,
                marks: [5, 5, 4, 5], icon: "books.vertical.fill", tintIndex: 2),
        Subject(id: "geo", name: "Геометрия", teacher: "Петрова Н. С.", average: 4.20,
                marks: [4, 4, 5, 4, 4], icon: "triangle.fill", tintIndex: 3),
        Subject(id: "phy", name: "Физика", teacher: "Кузнецов И. П.", average: 4.40,
                marks: [5, 4, 4, 5, 4], icon: "atom", tintIndex: 4),
        Subject(id: "chem", name: "Химия", teacher: "Морозова А. В.", average: 4.00,
                marks: [4, 4, 4, 5, 3], icon: "flask.fill", tintIndex: 5),
        Subject(id: "hist", name: "История", teacher: "Соколов Д. М.", average: 4.80,
                marks: [5, 5, 5, 4, 5], icon: "building.columns.fill", tintIndex: 6),
        Subject(id: "bio", name: "Биология", teacher: "Морозова А. В.", average: 4.33,
                marks: [4, 5, 4, 4], icon: "leaf.fill", tintIndex: 7),
        Subject(id: "eng", name: "Английский язык", teacher: "Волкова Т. Ю.", average: 4.75,
                marks: [5, 5, 4, 5], icon: "character.bubble.fill", tintIndex: 8),
        Subject(id: "inf", name: "Информатика", teacher: "Кузнецов И. П.", average: 5.00,
                marks: [5, 5, 5, 5], icon: "desktopcomputer", tintIndex: 9),
        Subject(id: "pe", name: "Физкультура", teacher: "Орлов С. В.", average: 4.60,
                marks: [5, 4, 5, 5], icon: "figure.run", tintIndex: 10),
        Subject(id: "art", name: "Изобразительное искусство", teacher: "Белова О. К.", average: 4.50,
                marks: [5, 4, 5], icon: "paintpalette.fill", tintIndex: 11)
    ]

    static let recentMarks: [Mark] = [
        Mark(id: "m1", subject: "Алгебра", value: 5, date: "Сегодня", weight: "×2", comment: "Контрольная работа"),
        Mark(id: "m2", subject: "Русский язык", value: 4, date: "Сегодня", weight: "×1", comment: "Устный ответ"),
        Mark(id: "m3", subject: "Физика", value: 5, date: "Вчера", weight: "×2", comment: "Лабораторная"),
        Mark(id: "m4", subject: "Геометрия", value: 4, date: "Вчера", weight: "×1", comment: "Самостоятельная"),
        Mark(id: "m5", subject: "История", value: 5, date: "8 декабря", weight: "×1", comment: "Доклад"),
        Mark(id: "m6", subject: "Химия", value: 3, date: "7 декабря", weight: "×1", comment: "Практическая"),
        Mark(id: "m7", subject: "Информатика", value: 5, date: "6 декабря", weight: "×2", comment: "Проект"),
        Mark(id: "m8", subject: "Английский язык", value: 5, date: "6 декабря", weight: "×1", comment: "Диктант"),
        Mark(id: "m9", subject: "Биология", value: 4, date: "5 декабря", weight: "×1", comment: "Тест"),
        Mark(id: "m10", subject: "Литература", value: 5, date: "4 декабря", weight: "×1", comment: "Сочинение")
    ]

    static let todayLessons: [Lesson] = [
        Lesson(id: "l1", number: 1, subject: "Алгебра", startTime: "08:30", endTime: "09:15",
               room: "каб. 214", teacher: "Петрова Н. С.", homework: "№ 345–348, стр. 82", tintIndex: 0),
        Lesson(id: "l2", number: 2, subject: "Русский язык", startTime: "09:25", endTime: "10:10",
               room: "каб. 108", teacher: "Смирнова Е. А.", homework: "Упр. 214, разбор", tintIndex: 1),
        Lesson(id: "l3", number: 3, subject: "Физика", startTime: "10:25", endTime: "11:10",
               room: "лаб. 305", teacher: "Кузнецов И. П.", homework: "Параграф 24, задачи 5–7", tintIndex: 4),
        Lesson(id: "l4", number: 4, subject: "История", startTime: "11:25", endTime: "12:10",
               room: "каб. 221", teacher: "Соколов Д. М.", homework: "Конспект § 18", tintIndex: 6),
        Lesson(id: "l5", number: 5, subject: "Английский язык", startTime: "12:25", endTime: "13:10",
               room: "каб. 117", teacher: "Волкова Т. Ю.", homework: "Unit 4, ex. 3–5", tintIndex: 8),
        Lesson(id: "l6", number: 6, subject: "Информатика", startTime: "13:20", endTime: "14:05",
               room: "каб. 402", teacher: "Кузнецов И. П.", homework: "Алгоритм в тетради", tintIndex: 9),
        Lesson(id: "l7", number: 7, subject: "Кружок «Робототехника»", startTime: "14:30", endTime: "15:30",
               room: "каб. 402", teacher: "Кузнецов И. П.", isExtra: true, tintIndex: 10)
    ]

    static let tomorrowLessons: [Lesson] = [
        Lesson(id: "t1", number: 1, subject: "Геометрия", startTime: "08:30", endTime: "09:15",
               room: "каб. 214", teacher: "Петрова Н. С.", homework: "№ 512–515", tintIndex: 3),
        Lesson(id: "t2", number: 2, subject: "Биология", startTime: "09:25", endTime: "10:10",
               room: "каб. 310", teacher: "Морозова А. В.", homework: "Таблица по теме", tintIndex: 7),
        Lesson(id: "t3", number: 3, subject: "Химия", startTime: "10:25", endTime: "11:10",
               room: "лаб. 308", teacher: "Морозова А. В.", homework: "Задачи 12–14", tintIndex: 5),
        Lesson(id: "t4", number: 4, subject: "Литература", startTime: "11:25", endTime: "12:10",
               room: "каб. 108", teacher: "Смирнова Е. А.", homework: "Глава 4, читать", tintIndex: 2),
        Lesson(id: "t5", number: 5, subject: "Физкультура", startTime: "12:25", endTime: "13:10",
               room: "спортзал", teacher: "Орлов С. В.", tintIndex: 10)
    ]

    static func weekSchedule() -> [ScheduleDay] {
        let calendar = Calendar.current
        let today = Date()
        let titles = ["Понедельник", "Вторник", "Среда", "Четверг", "Пятница", "Суббота"]
        var days: [ScheduleDay] = []
        for offset in 0..<6 {
            let date = calendar.date(byAdding: .day, value: offset, to: today) ?? today
            let title: String
            if offset == 0 { title = "Сегодня, \(titles[0])" }
            else if offset == 1 { title = "Завтра, \(titles[1])" }
            else { title = titles[min(offset, titles.count - 1)] }
            let lessons: [Lesson]
            if offset == 0 { lessons = todayLessons }
            else if offset == 1 { lessons = tomorrowLessons }
            else if offset == 5 {
                lessons = [
                    Lesson(id: "s\(offset)-1", number: 1, subject: "Классный час", startTime: "09:00",
                           endTime: "09:45", room: "каб. 214", teacher: "Петрова Н. С.", tintIndex: 1),
                    Lesson(id: "s\(offset)-2", number: 2, subject: "Проектная деятельность", startTime: "10:00",
                           endTime: "10:45", room: "каб. 402", teacher: "Кузнецов И. П.", tintIndex: 9)
                ]
            } else {
                lessons = todayLessons.enumerated().map { index, lesson in
                    Lesson(id: "d\(offset)-\(index)", number: lesson.number, subject: lesson.subject,
                           startTime: lesson.startTime, endTime: lesson.endTime, room: lesson.room,
                           teacher: lesson.teacher, isCancelled: index == 3 && offset == 3,
                           isReplaced: index == 4 && offset == 2,
                           replacement: index == 4 && offset == 2 ? "Английский язык (замена)" : nil,
                           isExtra: lesson.isExtra, homework: lesson.homework, tintIndex: lesson.tintIndex)
                }
            }
            days.append(ScheduleDay(id: "day-\(offset)", date: date, title: title, lessons: lessons))
        }
        return days
    }

    static let homework: [Homework] = [
        Homework(id: "h1", subject: "Алгебра", title: "№ 345–348, стр. 82",
                 description: "Решить задачи на квадратные уравнения. Обратить внимание на оформление: дано, решение, ответ.",
                 dueDate: "Сегодня, до 23:59", teacher: "Петрова Н. С.", isDone: true,
                 attachments: ["Учебник, § 21"], isUrgent: false, tintIndex: 0),
        Homework(id: "h2", subject: "Русский язык", title: "Упражнение 214",
                 description: "Синтаксический разбор предложений, выписать грамматические основы.",
                 dueDate: "Сегодня, до 23:59", teacher: "Смирнова Е. А.",
                 attachments: ["Карточка № 4"], isUrgent: true, tintIndex: 1),
        Homework(id: "h3", subject: "Физика", title: "Параграф 24, задачи 5–7",
                 description: "Задачи на закон Ома. Записать формулы и единицы измерения.",
                 dueDate: "Завтра, 08:00", teacher: "Кузнецов И. П.",
                 attachments: ["§ 24", "Сборник задач"], isUrgent: true, tintIndex: 4),
        Homework(id: "h4", subject: "История", title: "Конспект § 18",
                 description: "Реформы Александра II. Выписать даты и основные положения.",
                 dueDate: "Завтра, 11:00", teacher: "Соколов Д. М.",
                 attachments: [], isUrgent: false, tintIndex: 6),
        Homework(id: "h5", subject: "Английский язык", title: "Unit 4, exercises 3–5",
                 description: "Заполнить пропуски, составить 5 предложений в Present Perfect.",
                 dueDate: "12 декабря", teacher: "Волкова Т. Ю.", isDone: true,
                 attachments: ["Workbook p. 44"], isUrgent: false, tintIndex: 8),
        Homework(id: "h6", subject: "Информатика", title: "Алгоритм в тетради",
                 description: "Составить блок-схему алгоритма сортировки массива.",
                 dueDate: "13 декабря", teacher: "Кузнецов И. П.",
                 attachments: [], isUrgent: false, tintIndex: 9),
        Homework(id: "h7", subject: "Химия", title: "Задачи 12–14",
                 description: "Расчёты по уравнениям реакций, определить массу продукта.",
                 dueDate: "13 декабря", teacher: "Морозова А. В.",
                 attachments: ["Периодическая таблица"], isUrgent: false, tintIndex: 5),
        Homework(id: "h8", subject: "Литература", title: "Глава 4, читать",
                 description: "«Преступление и наказание», глава 4. Подготовить цитаты для сочинения.",
                 dueDate: "14 декабря", teacher: "Смирнова Е. А.",
                 attachments: [], isUrgent: false, tintIndex: 2)
    ]

    static let mealsBalance: Double = 845.50

    static let mealTransactions: [MealTransaction] = [
        MealTransaction(id: "mt1", date: "10 декабря", title: "Обед в столовой", amount: -165),
        MealTransaction(id: "mt2", date: "9 декабря", title: "Пополнение баланса", amount: 1000, icon: "plus.circle.fill"),
        MealTransaction(id: "mt3", date: "9 декабря", title: "Завтрак", amount: -95),
        MealTransaction(id: "mt4", date: "8 декабря", title: "Обед в столовой", amount: -165),
        MealTransaction(id: "mt5", date: "7 декабря", title: "Буфет", amount: -80)
    ]

    static let mealDays: [MealDay] = [
        MealDay(id: "md1", date: "Сегодня", breakfast: "Каша овсяная, чай, булочка", lunch: "Суп, котлета, пюре, компот"),
        MealDay(id: "md2", date: "Завтра", breakfast: "Сырники, какао", lunch: "Борщ, рыба, рис, сок"),
        MealDay(id: "md3", date: "12 декабря", breakfast: "Омлет, чай", lunch: "Суп, курица, гречка, кисель")
    ]

    static let attendance: [AttendanceRecord] = [
        AttendanceRecord(id: "a1", date: "10 декабря", subject: "Все уроки", status: "Присутствует"),
        AttendanceRecord(id: "a2", date: "9 декабря", subject: "Физика", status: "Отсутствовал", reason: "По болезни", isAbsent: true),
        AttendanceRecord(id: "a3", date: "8 декабря", subject: "Все уроки", status: "Присутствует"),
        AttendanceRecord(id: "a4", date: "7 декабря", subject: "Биология", status: "Опоздание", reason: "10 минут"),
        AttendanceRecord(id: "a5", date: "6 декабря", subject: "Все уроки", status: "Присутствует"),
        AttendanceRecord(id: "a6", date: "5 декабря", subject: "Химия", status: "Отсутствовал", reason: "Справка", isAbsent: true)
    ]

    static let classmates: [Classmate] = [
        Classmate(id: "c1", name: "Анна Соколова", isOnline: true, status: "В школе", tintIndex: 0),
        Classmate(id: "c2", name: "Дмитрий Орлов", isOnline: true, status: "На уроке", tintIndex: 1),
        Classmate(id: "c3", name: "Мария Кузнецова", isOnline: false, status: "Был(а) 15 мин назад", tintIndex: 2),
        Classmate(id: "c4", name: "Иван Петров", isOnline: true, status: "В школе", tintIndex: 3),
        Classmate(id: "c5", name: "София Морозова", isOnline: false, status: "Был(а) 2 ч назад", tintIndex: 4),
        Classmate(id: "c6", name: "Артём Волков", isOnline: true, status: "На перемене", tintIndex: 5),
        Classmate(id: "c7", name: "Полина Белова", isOnline: false, status: "Был(а) вчера", tintIndex: 6),
        Classmate(id: "c8", name: "Максим Смирнов", isOnline: true, status: "В школе", tintIndex: 7)
    ]

    static let circles: [Club] = [
        Club(id: "cl1", name: "Робототехника", category: "Техническое", schedule: "Вт, Чт · 14:30–15:30",
               place: "каб. 402", isEnrolled: true, icon: "gearshape.2.fill"),
        Club(id: "cl2", name: "Шахматный клуб", category: "Интеллектуальное", schedule: "Ср · 15:00–16:00",
               place: "каб. 210", isEnrolled: true, icon: "checkerboard.rectangle"),
        Club(id: "cl3", name: "Театральная студия", category: "Творческое", schedule: "Пт · 16:00–17:30",
               place: "актовый зал", isEnrolled: false, icon: "theatermasks.fill"),
        Club(id: "cl4", name: "Баскетбол", category: "Спортивное", schedule: "Пн, Сб · 15:00–16:30",
               place: "спортзал", isEnrolled: false, icon: "basketball.fill"),
        Club(id: "cl5", name: "Медиакласс", category: "Медиа", schedule: "Чт · 15:30–17:00",
               place: "каб. 118", isEnrolled: true, icon: "camera.fill"),
        Club(id: "cl6", name: "Олимпиадная математика", category: "Наука", schedule: "Сб · 10:00–11:30",
               place: "каб. 214", isEnrolled: false, icon: "function")
    ]

    static let softSkills: [SoftSkill] = [
        SoftSkill(id: "ss1", name: "Критическое мышление", value: 0.82, level: "Продвинутый",
                  comment: "Уверенно анализируешь информацию и аргументируешь выводы.", icon: "brain.head.profile"),
        SoftSkill(id: "ss2", name: "Коммуникация", value: 0.74, level: "Уверенный",
                  comment: "Хорошо работаешь в группе, ясно излагаешь мысли.", icon: "bubble.left.and.bubble.right.fill"),
        SoftSkill(id: "ss3", name: "Креативность", value: 0.68, level: "Развивающийся",
                  comment: "Предлагаешь нестандартные идеи в проектной работе.", icon: "lightbulb.fill"),
        SoftSkill(id: "ss4", name: "Самоорганизация", value: 0.88, level: "Продвинутый",
                  comment: "Стабильно сдаёшь работы в срок, планируешь нагрузку.", icon: "clock.fill"),
        SoftSkill(id: "ss5", name: "Командная работа", value: 0.79, level: "Уверенный",
                  comment: "Берёшь на себя ответственность за общий результат.", icon: "person.3.fill"),
        SoftSkill(id: "ss6", name: "Цифровые навыки", value: 0.91, level: "Эксперт",
                  comment: "Уверенно работаешь с данными, кодом и цифровыми сервисами.", icon: "desktopcomputer")
    ]

    static let workbook: [WorkbookEntry] = [
        WorkbookEntry(id: "w1", subject: "Алгебра", task: "Квадратные уравнения", date: "10 декабря", status: "Проверено", score: "5"),
        WorkbookEntry(id: "w2", subject: "Русский язык", task: "Синтаксический разбор", date: "10 декабря", status: "На проверке", score: "—"),
        WorkbookEntry(id: "w3", subject: "Физика", task: "Закон Ома", date: "9 декабря", status: "Проверено", score: "4"),
        WorkbookEntry(id: "w4", subject: "История", task: "Реформы XIX века", date: "8 декабря", status: "Проверено", score: "5"),
        WorkbookEntry(id: "w5", subject: "Английский язык", task: "Present Perfect", date: "7 декабря", status: "Проверено", score: "5"),
        WorkbookEntry(id: "w6", subject: "Химия", task: "Реакции замещения", date: "6 декабря", status: "На доработке", score: "3")
    ]

    static let events: [EventItem] = [
        EventItem(id: "e1", title: "Школьная научная конференция", date: "12 декабря", time: "14:00",
                  place: "Актовый зал", category: "Наука",
                  description: "Защита проектов по секциям: физика, информатика, биология. Регистрация до 11 декабря.",
                  icon: "atom", tintIndex: 4),
        EventItem(id: "e2", title: "Новогодний концерт", date: "20 декабря", time: "17:00",
                  place: "Актовый зал", category: "Творчество",
                  description: "Выступления классов, школьный хор и театральная студия. Вход по приглашениям.",
                  icon: "music.note", tintIndex: 2),
        EventItem(id: "e3", title: "Турнир по баскетболу", date: "14 декабря", time: "15:30",
                  place: "Спортзал", category: "Спорт",
                  description: "Сборные 8–9 классов. Поддержать команду можно без регистрации.",
                  icon: "basketball.fill", tintIndex: 8),
        EventItem(id: "e4", title: "Экскурсия в музей космонавтики", date: "16 декабря", time: "10:00",
                  place: "ВДНХ", category: "Экскурсия",
                  description: "Выездное мероприятие для 9-х классов. Сбор у школы в 09:30.",
                  icon: "airplane", tintIndex: 6)
    ]

    static let achievements: [Achievement] = [
        Achievement(id: "ach1", title: "Призёр олимпиады по математике", year: "2026", category: "Олимпиады", result: "2 место", icon: "medal.fill"),
        Achievement(id: "ach2", title: "Городской хакатон «ТехноМосква»", year: "2026", category: "Проекты", result: "Финалист", icon: "trophy.fill"),
        Achievement(id: "ach3", title: "Конкурс чтецов «Живое слово»", year: "2025", category: "Творчество", result: "1 место", icon: "star.fill"),
        Achievement(id: "ach4", title: "Сдача норм ГТО", year: "2025", category: "Спорт", result: "Золотой знак", icon: "figure.run"),
        Achievement(id: "ach5", title: "Олимпиада по информатике", year: "2025", category: "Олимпиады", result: "Призёр", icon: "desktopcomputer")
    ]

    static let gifts: [GiftItem] = [
        GiftItem(id: "g1", title: "Стикерпак «МЭШ»", cost: 120, description: "Набор цифровых стикеров для профиля.", icon: "face.smiling.fill", canAfford: true),
        GiftItem(id: "g2", title: "Билет в кино", cost: 450, description: "Один билет в кинотеатр-партнёр.", icon: "film.fill", canAfford: true),
        GiftItem(id: "g3", title: "Набор для творчества", cost: 700, description: "Скетчбук и маркеры.", icon: "paintbrush.fill", canAfford: true),
        GiftItem(id: "g4", title: "Рюкзак с логотипом", cost: 1500, description: "Мерч школьной программы.", icon: "bag.fill", canAfford: false),
        GiftItem(id: "g5", title: "Экскурсия в музей", cost: 900, description: "Групповая экскурсия для класса.", icon: "building.columns.fill", canAfford: true)
    ]

    static let stars: Int = 1240

    static let rating: [RatingRow] = [
        RatingRow(id: "r1", place: 1, name: "Мария Кузнецова", score: 4.94),
        RatingRow(id: "r2", place: 2, name: "Дмитрий Орлов", score: 4.88),
        RatingRow(id: "r3", place: 3, name: "Александр Иванов", score: 4.62, isMe: true),
        RatingRow(id: "r4", place: 4, name: "Анна Соколова", score: 4.55),
        RatingRow(id: "r5", place: 5, name: "Иван Петров", score: 4.41),
        RatingRow(id: "r6", place: 6, name: "София Морозова", score: 4.33),
        RatingRow(id: "r7", place: 7, name: "Артём Волков", score: 4.20),
        RatingRow(id: "r8", place: 8, name: "Полина Белова", score: 4.12),
        RatingRow(id: "r9", place: 9, name: "Максим Смирнов", score: 3.98)
    ]

    static func subject(for id: String) -> Subject? {
        subjects.first { $0.id == id }
    }

    static func gradeFor(_ subject: Subject) -> String {
        switch subject.id {
        case "s1": return "5"
        case "s2": return "3"
        case "s3": return "A"
        case "s4": return "ОСБ"
        default: return "5"
        }
    }

    static func tint(_ index: Int, _ theme: AppTheme) -> Color {
        let palette: [Color] = [
            theme.accent,      // 0 школьная синяя
            theme.success,     // 1 зелёная
            theme.warning,     // 2 янтарная
            theme.error,       // 3 красная
            Color(hex: 0x3E7C6B),  // 4 приглушённая бирюза
            Color(hex: 0x5B6AA8),  // 5 приглушённый индиго
            theme.moskvenok, // 6 синяя
            Color(hex: 0x8E6B7A),  // 7 приглушённая розовая
            Color(hex: 0x7A845E),  // 8 приглушённая оливковая
            Color(hex: 0x4A90A4),  // 9 приглушённый голубой
            Color(hex: 0x9C7A5E),  // 10 приглушённый коричневый
            Color(hex: 0x8A7A9C)   // 11 приглушённый лавандовый (не неоновый)
        ]
        return palette[abs(index) % palette.count]
    }
}
