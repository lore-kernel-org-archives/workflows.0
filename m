Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553660;
	b=fOgU/FFU3UeaGtq2IWEtuqzgJYdG5Ix+qWieMI/xnGzY16GdV2OoIUgRM9Jk/s/TcikV
	 A/ZsWc7I/r4jOzq4tkPQUcyym/Hn9azU6m/MIvtugQhDxi9UxdE7EBpOkYfmCGtvtU5SW
	 k/3EEur9eJmQAE9rtVYlxbpgz52b5ztdKXvo5tDRKkCpYQANL87SXj5xx3WqdTRAuTnv5
	 jcZIgREqU84m77wR2tW6cCzvtBEf5VHsWvgq7rT1gMmJm/zx+xxuYiExaWfQzXoHCnNOW
	 dE5M41PKDBGIoFm7rDQJZsEDhfGWnocNyLVW43wZV1bhTfMG6WDFsyYMUVTSrZFzfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
	b=he8AkssvoejdJwqAHewtQ8uSILXz+uKtNQLkK+0UzMPKHGnlGBEaZtIVQdbSC8FVaW73
	 5nCip2w/h1And55pHgQK/pRYKoqLYzf7L97Pi/4ZUuXOugxVuEQ3rBbuvWh18MAp6Ncha
	 ElK82JH7adXHGVZst7awfjSrj2N1O+ioSwtMdUSZ1k/3rP+STFbTXsteWAO9hbnDFuFSQ
	 C0q4MklgLPxJEDFwFohpZtP9gwG9CX7xNj/WC27LWpYo6hTMifZ+a6EInOhOe4pGOkk8k
	 8vF2ZAjLFOojNV82eVmS8iCGIQsypDaT8Tg+Cv06d7ki8n54lx9uE2Jzcj7IP4UKV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cSFmwWLe;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F58E606A31D
	for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 00:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F58E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cSFmwWLe
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1836012a12.3
        for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 16:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797553659; x=1798158459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=cSFmwWLeqlPGirh/BzPVc/SLv4eArNug0xfO758IZ6BlnxedlsJIvn2WkWHtwzPaIe
         p3FkRU+teb2Re/WtSnyNOLbtSOoXRQ45F7LQIHsuOJRoRzM6sQ11dF5pM5PSg8Ox4Pwh
         RlXlwKKQN65OX+LGVaQyf8/MDrpisoFP9ABnc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553659; x=1798158459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=z1EuCUx7Q7u8j6SJiq4UGdfCjAco14Rnm7U+FBcCgC6sEdk11pkXjeH7Mb5V4r1vB4
         oKjVN7lPKW5sfZ/EWCEPgfbPI7HlV1+WiFZ23Xh161kVG9jt3U8vYlo1GkZ5OasTj4mB
         3nmPaWfa52wBoDfYLEOdaMPeR6U1QxxFlr/rrucL1KcEjUoUVAuxGZ5uu1tYwIdiRf7A
         lri38f76M+Sfc/+OaRircHsb557EBmyMmh7aDv3GbvJgeGyl1EtrA+eF9VnOZvjTsxbE
         OLamQ628qPm6dpCIzuASdwZziIhA94tElEi5F3YCbCUdBpUSkLiqO0TisR0i4wAuHsnI
         XsWg==
X-Forwarded-Encrypted: i=1; AL+hErF6xw1kl+cKWhsIE5TJe03RT4qkm6zq9JCD6vlibw5PxrekJOSyeEycQo4h/449TDD+MG3yLw5D9tM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKL3lnEZsghyK5kK+NiBv0CsrixzYacKOgBlTwoS83XfNvzAal
	rO/qFm+0N5ZKDsWgkUG7v5zPNWprlXeJNZHZ/EfW/hdWRCFcZUlcgXvaYgKJdI31owNd7AYx7Ba
	NDb/e+zXv
X-Gm-Gg: AZFdTZfTFAQHifrqFomhFj58AC511/a4Tk8OtPTijEr4zDG+l1fGtU3TR1v9A+pzJu4
	ZK4W1UOpy+gxwBNjKXIpD21Xi8p02D+Dyu6zIRJlTsaRmUGKh2KZc7IMGU2yijBH6m7y9yW9t8F
	zYc1k4xZ5Xc3gAwwSEUim05VAKUDjzhXyMNvNo4YN4L6HPFk93aeDcMpAAhg73nCeZ+zBJFRdYN
	R+GUQ/kekYcZYd3msEFGDNS6T7ENqjYbKsNatEeylIEKQ8VIuMpN76zXe/y/bVLHZsAGpvM/zDt
	XTXwqXyeHJbsBHdlvHKaMawltBHDI1hRR4T/v2f1JxHpnZIhqqzTSqNHsqbRsk2NMUncABYKTJl
	ojUTjlthjEpH11plqAT861+cOlEHRPtN2JPaUZCcZCJWVeGt6ruV0D1t+Q21Qe1Nn3vNZu45gRe
	TWFQ3ssOlB8Pem7HChF4rRmskVmlHy+Y1/9sqKBbMKmLFs6JLFfoAXcFMRkFnRPNeMSQ/rbGKgx
	15FtwriziQQOgGRgIQg7LR3Q4dfc+RkyZyRtPMTAsLIhuOr5l0gCkFoTjiSpeGHuZ9ebQ9eHM1d
	+juQRWXAmxiJS/hq9VHhSRpoc5Q+8A3eaR+NEDURilz7BwkKVyjo2NyIXGFFcddgqTI0heFzsec
	4GJjRCDAxWzsSsFM=
X-Received: by 2002:a05:6402:3512:b0:6c3:7008:282f with SMTP id 4fb4d7f45d1cf-6cb348be107mr1985160a12.11.1797553658989;
        Thu, 17 Dec 2026 16:27:38 -0800 (PST)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com. [209.85.128.41])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm3487147a12.0.2026.12.17.16.27.36
        for <workflows@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:27:38 -0800 (PST)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13829105e9.1
        for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 16:27:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3GGznTICRWyHBkScNlmjpIjQHTplM9iu1KRv/zqU8xgZZP03OWoryMrP/Pto2zIjkUESryJrlSrU=@vger.kernel.org
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bd9df4516emr55595565e9.2.1797553655959; Thu, 17 Dec 2026
 16:27:35 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217073956.16265-1-evers_chen@163.com>
In-Reply-To: <20261217073956.16265-1-evers_chen@163.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 16:27:24 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
X-Gm-Features: Aa3M54rJQI8KToNKS3zcWKKhdH8L--8s5BchnQWhSXlsDUxXKnGYkAzT5JL0sTQ
Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
Subject: Re: [PATCH] docs: kgdb: Recommend a dedicated port with nokgdbroundup
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net, 
	gregkh@linuxfoundation.org, jirislaby@kernel.org, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net, 
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:40=E2=80=AFPM Xionggui Chen <evers_chen@163.com>=
 wrote:
>
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> The kgdboc documentation describes how to share a serial port with
> the system console. With nokgdbroundup, other CPUs keep running and
> can service receive interrupts on that port while kgdboc polls it.
>
> On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
> eight boots when the UART interrupt and KGDB ran on different CPUs
> with roundup disabled. All eight attempts with roundup enabled
> succeeded.
>
> Recommend a dedicated serial port next to the description of console
> sharing so users can take this into account when configuring kgdboc.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>  Documentation/process/debugging/kgdb.rst | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/Documentation/process/debugging/kgdb.rst b/Documentation/pro=
cess/debugging/kgdb.rst
> --- a/Documentation/process/debugging/kgdb.rst
> +++ b/Documentation/process/debugging/kgdb.rst
> @@ -145,6 +145,13 @@ built-in or a kernel loadable module. You can only m=
ake use of
>  ``kgdbwait`` and early debugging if you build kgdboc into the kernel as
>  a built-in.
>
> +.. note::
> +
> +   With ``nokgdbroundup``, use a dedicated serial port for kgdboc.
> +   If you share the port with the system console, another CPU may
> +   handle receive interrupts and read characters intended for kgdboc.
> +   This can disrupt communication with GDB.

Hmmm. Documenting this here seems like it makes `nokgdbroundup` an
officially supported way to run kdb/kgdb. I'm not actually convinced
it is. In general, I wouldn't expect kdb/kgdb to work particularly
well in this mode. The debugger, for the most part, assumes that all
the CPUs are stopped. While things might sorta work OK if they're not,
I wouldn't rely on it and wouldn't suggest it to anyone.

Grepping for `nokgdbroundup` today shows zero hits in the
Documentation directory. The only hit is in code, which it looks
pretty clear that people shouldn't _really_ use this option unless
they're actively debugging roundup problems.

/*
 * If you are debugging a problem where roundup (the collection of
 * all other CPUs) is a problem [this should be extremely rare],
 * then use the nokgdbroundup option to avoid roundup. In that case
 * the other CPUs might interfere with your debugging context, so
 * use this with care:
 */

This makes it feel like this isn't truly a documented / expected way
to run kgdb, and thus it sorta feels like it doesn't belong in
Documentation? ...or it should be couched with a lot more warnings.

Maybe it would be better just to update the in-code comment warning
that if you use the option, you shouldn't use it together with a
console on the same serial port.

-Doug
