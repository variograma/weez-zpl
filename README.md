
# Weez-ZPL

Inspired by [w3blogfr/zebra-zpl](https://github.com/w3blogfr/zebra-zpl)

This library will help you to quickly generate ZPL code for your Zebra printer.

Library support only most commons ZPL commons (Text, Code bar 39)

For the moment, library was tested on Zebra 300 dpi with native font zebra-0.

But you can insert natif zpl at all times.

You can also fork this project and share code if you make this library better.

## Running tests

Run PHPStan (static analysis) and PHPUnit in a single command via Docker:

```bash
docker compose run --rm --build tests
```

The `--build` flag rebuilds the image on every run, which is required in CI to pick up any changes to the `Dockerfile` or system dependencies. Omit it locally when you only changed PHP files and want a faster iteration.

This builds a PHP 8.3 image (with GD), installs Composer dependencies via the lock file, runs PHPStan at level 8 targeting PHP 8.3, then runs the full PHPUnit 11 suite with deprecation failures enabled. No local PHP installation required.

## Getting started

Install dependencies locally (requires PHP 8.3 and Composer):

```bash
composer install
```

Then run the tools individually:

```bash
vendor/bin/phpstan analyse --configuration=phpstan.neon.dist
vendor/bin/phpunit --configuration=phpunit.xml.dist
```

## Usage

```php
//Init Label
$zebraLabel = new ZebraLabel(912, 912);
$zebraLabel->setDefaultZebraFont(new ZebraFont(ZebraFont::ZEBRA_ZERO));
//Add Text element
$zebraLabel->addElement(new ZebraText(10, 84, "Product:", 14));
$zebraLabel->addElement(new ZebraText(395, 84, "Camera", 14));

$zebraLabel->addElement(new ZebraGraficBox(10, 100, 800, 5));

$zebraLabel->addElement(new ZebraText(10, 161, "CA201212AA", 14));

//Add Code Bar 39
$zebraLabel->addElement(new ZebraBarCode39(10, 297, "CA201212AA", 118, 2, 2));

$zebraLabel->addElement(new ZebraText(10, 365, "Qté:", 11));
$zebraLabel->addElement(new ZebraText(180, 365, "3", 11));
$zebraLabel->addElement(new ZebraText(317, 365, "QA", 11));

$zebraLabel->addElement(new ZebraText(10, 520, "Ref log:", 11));
$zebraLabel->addElement(new ZebraText(180, 520, "0035", 11));
$zebraLabel->addElement(new ZebraText(10, 596, "Ref client:", 11));
$zebraLabel->addElement(new ZebraText(180, 599, "1234", 11));
//Add Image from path
$zebraLabel->addElement(new ZebraImage(350, 850, '/path/to/image.png'));
//Add Qr Code
$zebraLabel->addElement(new ZebraQrCode(350, 297, 'test'));

echo $zebraLabel->getZplCode();
```

## Native code

If you need to customise your label:

```php
$zebraLabel->addElement(new ZebraNativeZpl("^KD0\n"));
/*
You can also use the helper ZplUtils::zplCommand to generate a ZPL command:
*/
ZplUtils::zplCommand("A", ["0", "R"]); // returns ^A,0,R
```

## ZPL Viewer

http://labelary.com/viewer.html

> Written with [StackEdit](https://stackedit.io/).
