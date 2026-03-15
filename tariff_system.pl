% Основні предикати:
% client(Name).
% usage_profile(Name, CallsPerMonth, GbPerMonth).

% tariff(Id, MinCalls, MaxCalls, MinGb, MaxGb, Price).

% recommended_tariff(Client, TariffId).

% all_recommended_tariffs(Client, TariffList).

% advise_tariff_for(Client, Tariff).


% БАЗА ФАКТІВ
% КлієнтиИ
client(anna).
client(oleg).
client(maria).
client(ivan).
client(dmytro).
client(kate).
client(petro).

% Профіль використання
% usage_profile(Name, CallsPerMonth, GbPerMonth)

usage_profile(anna, 50, 10).
usage_profile(oleg, 300, 5).
usage_profile(maria, 120, 40).
usage_profile(ivan, 20, 80).
usage_profile(dmytro, 200, 60).
usage_profile(kate, 30, 5).
usage_profile(petro, 90, 25).

% Тарифні плани
% tariff(Id, MinCalls, MaxCalls, MinGb, MaxGb, Price)

tariff(basic, 0, 100, 0, 10, 10).
tariff(calls, 100, 500, 0, 20, 15).
tariff(internet, 0, 100, 20, 100, 20).
tariff(premium, 100, 1000, 50, 200, 35).

% ПРАВИЛА ЕКСПЕРТНОЇ СИСТЕМИ
% Правило 1
% Якщо мало дзвінків і мало інтернету базовий тариф
recommended_tariff(Client, basic) :-
    usage_profile(Client, Calls, Gb),
    Calls =< 100,
    Gb =< 10.

% Правило 2
% Якщо багато дзвінків і мало інтернету тариф для дзвінків
recommended_tariff(Client, calls) :-
    usage_profile(Client, Calls, Gb),
    Calls > 100,
    Gb < 20.

% Правило 3
% Якщо мало дзвінків і багато інтернету інтернет тариф
recommended_tariff(Client, internet) :-
    usage_profile(Client, Calls, Gb),
    Calls < 100,
    Gb > 20.

% Правило 4
% Якщо багато дзвінків і багато інтернету преміум тариф
recommended_tariff(Client, premium) :-
    usage_profile(Client, Calls, Gb),
    Calls > 100,
    Gb > 50.

% Правило 5
% Якщо середні дзвінки і середній інтернет універсальний інтернет тариф
recommended_tariff(Client, internet) :-
    usage_profile(Client, Calls, Gb),
    Calls >= 50,
    Calls =< 100,
    Gb >= 20.

% Правило 6
% Якщо дуже мало використання базовий тариф
recommended_tariff(Client, basic) :-
    usage_profile(Client, Calls, Gb),
    Calls < 50,
    Gb < 10.

% Зібрати всі рекомендовані тарифи для клієнта
all_recommended_tariffs(Client, TariffList) :-
    findall(Tariff,
            recommended_tariff(Client, Tariff),
            TariffList).

% Отримати рекомендацію тарифу для клієнта
advise_tariff_for(Client, Tariff) :-
    recommended_tariff(Client, Tariff).

% Показати всі можливі тарифи для клієнта
advise_all_tariffs(Client, List) :-
    all_recommended_tariffs(Client, List).