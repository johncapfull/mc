# jay_mc

Это мой личный форк репозитория mc из `https://github.com/johncapfull/mc/tree/master`
Проект mc.sublime-project, сконфигурирован вместе с clangd.

Статус: собран и используется

## Что это за бранч и репо?

Рабочий бранч: jcm
Последний релизный тег: tags/4.8.33

В него я периодически руками подсасываю апстрим по релизным тегам
Последний релизный тег, который был подсосан: `4.8.32`

По факту решил на этом бранче и остановиться вообще, то есть не тащить больше изменения из апстрима.


## Как собрать

Вызыать `jaymc-build.sh`

--> Соберет в ./src/mc


Если хочется совсем руками:
```
./autogen.sh

./configure --disable-silent-rules --without-x --with-screen=slang --enable-vfs-sftp --prefix=/opt/homebrew/Cellar/midnight-commander/4.8.33 --libdir=/opt/homebrew/Cellar/midnight-commander/4.8.33/lib

# опционально --disable-debug

make
```

## Подменяем нашим mc хоумбрющный
Make symlink:
```
 ./src/mc -> /opt/homebrew/Cellar/midnight-commander/4.8.33/libexec/bin/mc
```

## Как понять и найти инфу с чем собирали
```
./mc --configure-options
```

Где скины:
/opt/homebrew/Cellar/midnight-commander/4.8.33/share/mc/skins

## Как дебажить

```
    // при помощи sleep, чтобы было видно что printf пишет:
    printf("### 1 = %d\n", lc_mcview->mode_flags.img);
    sleep(3);
```

## slang VS ncurses
У mc есть два варианта поддержки рендеринга: slang и ncurses.
Несмотря на то, что slang более старый и используется по-дефолту при сборке mc на homebrew и ubuntu, я понемногу пробовал перейти на ncurses как основная либа для macos.

`--with-screen=ncurses` - с этим собирается, но выглядит не так прикольно, тк нет double=линий


## Фичи

- Тоггл коммандлайна [in progress] 

- Find: сделать строку поиска контента под строкой имени файла, а не справа
  (это в диалоге find)
- Клик третьей копкой мыши переходит по текущему выбранному, чтобы колесиком навигироваться

- +MC тормозит на старте, тут воркэраунд есть
  Вроде пофиксили, пока не воспроизводилось
  https://github.com/MidnightCommander/mc/issues/4625


- +Сортировка без учета регистра: 
    (`str_utf8_create_key_nocase()` в `lib/strutil/strutilutf8.c`).
    Тикеты в оригинальном гитхабе: #1978, #2330, #1894.

- +Просмотр картинок во вьюере (F3) для iTerm2, через inline images (OSC 1337).
    Включается в `~/.config/mc/mc.ext.ini` флагом `%view{img}`:
    ```
    [Include/image]
    View=%view{img}
    ```
    Можно и через команду: `View=%view{img} some-converter %f` (её stdout должен быть картинкой).
    Код: `mcview_display_img()` в `src/viewer/display.c`. Картинка рисуется мимо slang,
    поэтому перед отправкой проверяем `tty_region_is_blank()` / `tty_get_touch_count()` (lib/tty),
    чтобы не слать её повторно на каждую перерисовку. Режим сбрасывается после просмотра.

- +CopyToClipboard в редакторе по alt+c, который забинжен на cmd+c в iterm

- +Выпилен `use_persistent_buffer`, чтобы не висло (все равно общий буфер для cmdbar / ctrl+o не работает)

- +Xcode project (delme) -> deprecated, переехали в саблайм + clangd.

## Где установлен в homebrew?

```
/opt/homebrew/Cellar/midnight-commander/4.8.33
```

Формула:
https://github.com/Homebrew/homebrew-core/blob/b7f2319966f1b601c21fcd7b9b412f8cf25593f3/Formula/m/midnight-commander.rb


## Как делал конфиг clangd
```
brew install bear
bear -- make

# --> появился файл compile_commands.json
```

## Подсос тегов из апстрима
Например, мы хотим поднять jcdev до уровня релиза 4.8.32. Как сделать:
```
git fetch --tags upstream
git checkout tags/4.8.33 -b release-4.8.33

# git checkout tags/4.8.32 -b release-4.8.32

```

Как был добавлен апстрим сюда (сделано ранее):
`git remote add upstream git@github.com:MidnightCommander/mc.git`


