unit USalesData;

{ TMS FNC Dashboard Pack demos - the sample orders of the Finance and Sales Cockpit

  Every figure on the four pages is counted from the same list of orders, through the same filter. }

interface

const
  CMonthNames: array[0..11] of string = ('January', 'February', 'March', 'April', 'May', 'June', 'July', 'August',
    'September', 'October', 'November', 'December');
  CRegions: array[0..5] of string = ('Benelux', 'Germany', 'France', 'Nordics', 'Iberia', 'Other');
  CProducts: array[0..2] of string = ('Software', 'Hardware', 'Service');
  CChannels: array[0..3] of string = ('Web shop', 'Partners', 'Stores', 'Phone');
  CDepartments: array[0..5] of string = ('Sales', 'Marketing', 'Development', 'Support', 'Offices', 'Travel');
  { per department in thousands of euro, January to September }
  CBudget: array[0..5] of Double = (1240, 620, 1910, 540, 310, 95);
  CActual: array[0..5] of Double = (1185, 688, 1872, 551, 296, 121);
  CLastMonth = 8;

type
  TOrderStatus = (osPaid, osOpen, osLate);

  TOrder = record
    Number: Integer;
    { the year is this year or last year; the month counts from 0 }
    LastYear: Boolean;
    Month, Day: Integer;
    Region, Product, Channel, Customer: Integer;
    Amount, Cost: Double;
    NewCustomer: Boolean;
    Status: TOrderStatus;
  end;

  { -1 stands for all }
  TOrderFilter = record
    FirstMonth, LastMonth: Integer;
    Region, Product: Integer;
  end;

  TTotals = record
    Orders, NewCustomers: Integer;
    Revenue, Cost, OpenAmount: Double;
    PerMonth: array[0..11] of Double;
    CostPerMonth: array[0..11] of Double;
    PerChannel: array[0..3] of Double;
  end;

const
  CStatusTexts: array[TOrderStatus] of string = ('Paid', 'Open', 'Late');
  CCustomers: array[0..11] of string = ('Atelier Nord', 'Brasserie Lune', 'Garage Martin', 'Hotel du Port',
    'Imprimerie Sud', 'Jardin Vert', 'Librairie Rive', 'Optique Clair', 'Bakery Holm', 'Studio Kern', 'Casa Verde',
    'Harbour Tools');

var
  Orders: array of TOrder;

procedure CreateOrders;
function MatchesFilter(const AOrder: TOrder; const AFilter: TOrderFilter; ALastYear: Boolean): Boolean;
function CountOrders(const AFilter: TOrderFilter; ALastYear: Boolean): TTotals;

implementation

{ the next number of a fixed row, so the demo shows the same orders every time }
function NextNumber(var ASeed: Integer; ACount: Integer): Integer;
begin
  ASeed := (ASeed * 421 + 1663) mod 7875;
  Result := ASeed * ACount div 7875;
end;

{ picks a number with the chance of each in percent }
function Pick(var ASeed: Integer; const AChances: array of Integer): Integer;
var
  n: Integer;
begin
  n := NextNumber(ASeed, 100);
  Result := 0;
  while (Result < High(AChances)) and (n >= AChances[Result]) do
  begin
    n := n - AChances[Result];
    Inc(Result);
  end;
end;

procedure CreateOrders;
const
  CCount = 9900;
var
  I, seed: Integer;
  o: TOrder;
begin
  seed := 2026;
  SetLength(Orders, CCount);
  for I := 0 to CCount - 1 do
  begin
    // the newest order first: this year, then last year
    o.Number := 20000 - I;
    o.LastYear := I >= 5214;
    if o.LastYear then
      o.Month := CLastMonth - (I - 5214) * (CLastMonth + 1) div (CCount - 5214)
    else
      o.Month := CLastMonth - I * (CLastMonth + 1) div 5214;
    o.Day := 1 + NextNumber(seed, 28);
    o.Region := Pick(seed, [30, 25, 16, 15, 8, 6]);
    o.Product := Pick(seed, [48, 32, 20]);
    o.Channel := Pick(seed, [44, 31, 18, 7]);
    o.Customer := NextNumber(seed, Length(CCustomers));
    // orders grow over the year
    o.Amount := (400 + NextNumber(seed, 1500)) * (0.9 + o.Month * 0.03);
    o.Cost := o.Amount * (0.55 + NextNumber(seed, 100) / 1000);
    // last year: smaller orders and a lower margin
    if o.LastYear then
    begin
      o.Amount := o.Amount * 0.97;
      o.Cost := o.Cost * 0.99;
    end;
    o.NewCustomer := NextNumber(seed, 100) < 6;
    o.Status := osPaid;
    if I < 700 then
      o.Status := TOrderStatus(Pick(seed, [55, 35, 10]));
    Orders[I] := o;
  end;
end;

function MatchesFilter(const AOrder: TOrder; const AFilter: TOrderFilter; ALastYear: Boolean): Boolean;
begin
  Result := (AOrder.LastYear = ALastYear) and (AOrder.Month >= AFilter.FirstMonth) and
    (AOrder.Month <= AFilter.LastMonth) and ((AFilter.Region < 0) or (AOrder.Region = AFilter.Region)) and
    ((AFilter.Product < 0) or (AOrder.Product = AFilter.Product));
end;

function CountOrders(const AFilter: TOrderFilter; ALastYear: Boolean): TTotals;
var
  I: Integer;
  o: TOrder;
begin
  Result.Orders := 0;
  Result.NewCustomers := 0;
  Result.Revenue := 0;
  Result.Cost := 0;
  Result.OpenAmount := 0;
  for I := 0 to High(Result.PerMonth) do
  begin
    Result.PerMonth[I] := 0;
    Result.CostPerMonth[I] := 0;
  end;
  for I := 0 to High(Result.PerChannel) do
    Result.PerChannel[I] := 0;
  for I := 0 to High(Orders) do
  begin
    o := Orders[I];
    if not MatchesFilter(o, AFilter, ALastYear) then
      Continue;
    Inc(Result.Orders);
    if o.NewCustomer then
      Inc(Result.NewCustomers);
    Result.Revenue := Result.Revenue + o.Amount;
    Result.Cost := Result.Cost + o.Cost;
    if o.Status <> osPaid then
      Result.OpenAmount := Result.OpenAmount + o.Amount;
    Result.PerMonth[o.Month] := Result.PerMonth[o.Month] + o.Amount;
    Result.CostPerMonth[o.Month] := Result.CostPerMonth[o.Month] + o.Cost;
    Result.PerChannel[o.Channel] := Result.PerChannel[o.Channel] + o.Amount;
  end;
end;

end.
