#import "../meta.typ": *
#import "../types.typ": type-expr, ptr, builtin-types

#rule-h(<wf>)
= Корректность модуля

#rule(<wf.intro>)
В данном разделе перечисляются дополнительные требования к @def:module[модулю], необходиые для обеспечения его корректности.

#rule-h(<wf.def-recursion>)
== Рекурсия в определениях

#rule(<wf.def-recursion.intro>)
#def("def")[Определение] @def:entity[сущности] задаёт её содержание сверх имён сущности и вложенных в неё.
Например, типы и инициализирующие выражения @def:variable-decl[объявлений переменных], @def:fn-body[тела функциональных сущностей] и т. д.

#rule(<wf.def-recursion.restriction>)
В определении сущности в общем случае запрещено обращаться к ней самой, за исключением явно оговоренных в данной спецификации случаев.
#sema-err-def[Рекурсивное определение][Нарушение запрета — семантическая ошибка.]

#example[
  Например, в @def:struct-decl[объявлении структурного типа] $T$ нельзя объявить поле типа $T$; следующий код ошибочен:

  ```libsl
  struct Recursive {
    val children: array<Recursive>;
  }
  ```
]

#impl-spec(impls.rs)[
  Запрет не реализован.
]

#rule(<wf.def-recursion.parametrized>)
Запрет рекурсивного определения также распространяется на @def:parametrized-entity[параметризованные сущности]: кроме оговоренных случаев, объявление не может обращаться к @def:type-constructor[типовому конструктору] определяемой сущности.

#example[
  Данный пример ошибочен:

  ```libsl
  struct Param<T> {
    val inner: Param<int32>;
  }
  ```
]

#impl-spec(impls.rs)[
  Запрет не реализован.
]

#rule(<wf.def-recursion.transitive>)
Запрет транзитивен: взаимная рекурсия также запрещена.

#example[
  Данный пример ошибочен:

  // FIXME: setting lang: "libsl" causes a stack overflow...
  ```
  typealias A<T> = B<T>;
  typealias B<T> = A<T>;
  ```
]

#example[
  Данный пример ошибочен:

  ```libsl
  val x: int32 = y + 1;
  val y: int32 = x - 1;
  ```
]

#impl-spec(impls.rs)[
  Запрет не реализован.
]

#rule(<wf.def-recursion.pointer>)
В определении типа $T$ допускается использовать @def:pointer-type[тип указателя] #type-expr(ptr($T$)).

#example[
  Следующий код является корректным:

  ```libsl
  struct List<T> {
    var next: *List<T>;
  }
  ```
]

#rule(<wf.def-recursion.param>)
Параметры @def:annotation-decl[аннотаций] и @def:constructor-variable[переменные конструктора автомата] не могут обращаться друг к другу в выражениях по умолчанию.
#sema-err-def[Использование параметров в выражениях по умолчанию][Такое их использование — семантическая ошибка.]

#impl-spec(impls.rs)[
  Проверка отсутствует.
]

#rule-h(<wf.init-expr>)
== Инициализирующие выражения

#rule(<wf.init-expr.global>)
@def:variable-init-expr[Инициализирующие выражения] @def:global-variable[глобальных переменных] должны быть @def:simple-expr[простыми].
#sema-err-def[Использование непростого инициализирующего выражения в объявлении глобальной переменной][Использование непростого выражения — семантическая ошибка.]

#impl-spec(impls.rs)[
  Проверка отсутствует.
]

#rule(<wf.init-expr.field>)
@def:variable-init-expr[Инициализирующие выражения] @def:field[полей] должны быть @def:simple-expr[простыми].
#sema-err-def[Использование непростого инициализирующего выражения в объявлении поля][Использование непростого выражения — семантическая ошибка.]

#impl-spec(impls.rs)[
  Проверка отсутствует.
]

#rule(<wf.init-expr.annotation>)
Аргументы @def:annotation[аннотаций] должны быть @def:simple-expr[простыми].
#sema-err-def[Использование непростого выражения как аргумента аннотации][Использование непростого выражения — семантическая ошибка.]

#impl-spec(impls.rs)[
  Проверка отсутствует.
]

#rule-h(<wf.prev-expr>)
== Выражение предыдущего значения

@def:prev-expr может использоваться только в @def:pred[предикатах] и @def:fn-body[телах] @def:function-decl[функций] (включая @def:constructor-decl[функций-конструкторов] и @def:destructor-decl[функций-деструкторов]).
#sema-err-def[Использование выражения предыдущего значения в недопустимых местах][Использование выражения в иных местах — семантическая ошибка.]

#impl-spec(impls.rs)[
  Проверка отсутствует.
]
