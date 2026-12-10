program integral;
uses Crt;
type
  itempar=array[1..3] of real;
var
  current: integer;
  key: char;
  leave: boolean;
  absPogr,otnPogr:real;
  itempars: itempar = (0,0,0);
function Checker(const arr: itempar;current:integer):boolean;
var
   errors: array[1..4] of string = ('Некорректно введены пределы интегрирования. Точки совпадают либо значение точки конца меньше значения точки начала.', 
  'Некорректно введён шаг интегрирования. Введённое значение отрицательно либо равно нулю.', 
  'Невозможно разбить выбранный отрезок на прямоугольники с текущим шагом интегрирования.',
  'Первая точка находится в области, где значение функции отрицательно.'
 );
begin
  Checker:=true;
  case current of
    4,6:
    begin
    if (arr[2]<=arr[1]) then begin writeln(errors[1]); Checker:=false; end;
    if (arr[3]<=0) then begin writeln(errors[2]); Checker:=false; end
    else if (Round((arr[2]-arr[1])/arr[3])=0) then begin writeln(errors[3]);Checker:=false; end;
    if (arr[1]<-1.90416) then begin writeln(errors[4]);Checker:=false; end;
    end;
    5:
    begin
    if (arr[2]<=arr[1]) then begin writeln(errors[1]);Checker:=false; end;
    if (arr[1]<-1.90416) then begin writeln(errors[4]); Checker:=false; end;
    end;
end;
end;

function Calculate(const arr: itempar): real;
var
  n, i: integer;
  p, x, h: real;
begin
  p := 0;
  n := Round((arr[2] - arr[1]) / arr[3]);
  h := arr[3];
  for i := 1 to n do 
  begin
    x := (arr[1] + (i - 1) * h) + (h / 2);
    p := p + (x * x * x - x + 5);
  end;
  Calculate := p * h;
end;


function ACalculate(const arr: itempar):real;
begin
   ACalculate := ((arr[2]*arr[2]*arr[2]*arr[2]/4)-(arr[2]*arr[2]/2)+5*arr[2])-((arr[1]*arr[1]*arr[1]*arr[1]/4)-(arr[1]*arr[1]/2)+5*arr[1]);
end;

procedure Pogr(const arr: itempar; var absPogr, otnPogr: real);
var
  p, x: real;
begin
  p := Calculate(arr);  
  x := ACalculate(arr);
  absPogr := Abs(x - p);
  otnPogr := (absPogr / Abs(x)) * 100;
end;
procedure GUI(current: integer);
var
  i, j: integer;
    items: array[1..7] of string = (
    '1. Ввод пределов интегрирования',
    '2. Ввод шага интегрирования',
    '3. Информация о функции и корне',
    '4. Численный расчёт методом средних прямоугольников',
    '5. Расчёт точного значения',
    '6. Оценка абсолютной и относительной погрешности',
    '7. Выход из программы'
  );
begin
  ClrScr; 
  writeln('=== МЕНЮ ===');
  writeln;
  for i := 1 to 7 do
  begin
    if i = current then
    begin
      TextColor(Yellow);
      writeln('> ', items[i]);
      write('   ');
      for j := 1 to Length(items[i]) do write('-');
      writeln;
      TextColor(LightGray);
    end
    else
    begin
      writeln('   ', items[i]);
      writeln;
    end;
  end;
  writeln('Введённые данные:');
  writeln;
  writeln('Пределы интегрирования: ',itempars[1],' ', itempars[2]);
  writeln('Шаг интегрирования: ',itempars[3]);
end;



begin
  current := 1;
  leave := false;
  repeat
    
    GUI(current);
    key := ReadKey; 
    if (key = #0) then
    begin
      key := ReadKey;
      case key of
        #38: 
          begin
            current-=1;
            if current<1 then current:= 7;
          end;
        #40: 
          begin
            current+=1;
            if current>7 then current:= 1;
          end;
      end;
    end;
    if key = #13 then
    begin
      ClrScr;
      case current of
        1: 
          begin
            writeln('Вы выбрали: Ввод пределов интегрирования.');
            writeln('Пожалуйста, введите их в числовом формате в порядке: начало, конец.');
            readln(itempars[1],itempars[2]);
          end;
        2: 
          begin
            writeln('Вы выбрали: Ввод шага интегрирования.');
            writeln('Пожалуйста, введите его в числовом формате');
            readln(itempars[3]);
          end;
        3: 
          begin
            writeln('Вы выбрали: Информация о функции и корне');
            writeln('Функция x^3-x+5: кубическая парабола, возрастающая везде, кроме промежутка от -0.577 до 0.577, где функция убывает. Единственный корень примерно равен -1.9.');
          end;
        4: 
          begin
            writeln('Вы выбрали: Численный расчёт методом средних прямоугольников');
            if (Checker(itempars,current)=false) then writeln('Ошибка! Перепроверьте свои входные данные и попробуйте ещё раз.')
            else writeln(Calculate(itempars):0:8);
          end;
        5: 
          begin
            writeln('Вы выбрали: Расчёт точного значения');
            if (Checker(itempars,current)=false) then writeln('Ошибка! Перепроверьте свои входные данные и попробуйте ещё раз.')
            else writeln(ACalculate(itempars):0:8);
          end;
        6: 
          begin
            writeln('Вы выбрали: Оценка абсолютной и относительной погрешности');
            if (Checker(itempars,current)=false) then writeln('Ошибка! Перепроверьте свои входные данные и попробуйте ещё раз.')
            else 
            begin
              Pogr(itempars, absPogr, otnPogr);
              writeln('Абсолютная погрешность: ', absPogr:0:8);
              writeln('Относительная погрешность: ', otnPogr:0:8, '%');
              end;
          end;
        7: 
          begin
            leave := true;
          end;
      end;
      if not leave then
        begin
        writeln;
        writeln('Нажмите любую клавишу для возврата в меню...');
        ReadKey;
        end;
    end;

  until leave;
end.
