Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548044;
	b=Wxot/2zNLeF9CZEae1nlHGpsssIsOFYis87sWYcZGLPuGVyWmBLv51s9h2h5wLt8n2Ez
	 wbUGKzfXwjK0OERIax5NIIhooEGPnfezno4pynxWA+0O4m0rMjg5LDivdnyd8O1Ed2EnR
	 MUkCTKec7KJbRkWB5ndZ0Kb2OIxx5K0lZ9PBiEcj2C4YPk5rydilCgAdhL30n+s/risob
	 3a0BWtapy7wUUZhpdzvCbZ2sSGIxfMCjOL9ZPwMPGMPRJ+CYmLdIf3eeG3guyKvOU8cqk
	 SzouIT3VWhkgCVkofgwsq5qQba6dbX3yKd9mCZ2624xs17z4ZMIe5VshwcG2xAj41yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
	b=Y7Wv+d1kZC4vK7zxh5fVY1lxWqMZeuhsV0QM/vbPbu38CJRNyuyl+57qO6FCN0OKEmhA
	 OCv3xUgeGOaD3EqpEVJ/9KMjjfA580Jy48Z9VFN0Sdh38M4BYEOuOVZQdL3xaJNIIvdde
	 XgwBXU9I2SrmCwNg4dmuD+5A8QJFpS92Sbt9DlwoudIBOU8tCUCdD/lfpbC8JNR1DUuh9
	 +ujely13u5AWRdBB0dg8ZVDEm5XEiY0yE5FWLvKnvi5gRdrKmCWkcs6/4QXJmh0tr69FJ
	 GP+FHqAVC1tL7ssHY/xeHZ8IDvgV41PYc/cL4zUZKh1VO/bBosr0KmoTrSbxAeZ/y8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE344606A32D
	for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 22:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE344606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1457769a12.0
        for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=FA0lc4omQoKkkqK8K3/+I47SlihB6LSXTTPkt52sScYu1NzU2o1i/6SH40jKYbD5wA
         JieVXeWSpYMUc20utd/7F1SNUTEP8XD4aYrgilBpV5ETL9h6pE+QaBKwrNjatPJCz6TM
         42RdrCQHXOj6xjxA0/AmkASaRNovWPlbxpMBPutVe9+IRZqTqdE9UEit7UDDE9y0E7No
         H0Iwz2ko3Vi/0qxk92RQql9Eg612GT2tR5NT8XaFRewn5q8wLQNMFTGZoNtorJ8k5Oyn
         PiZoY/g/zf2WVpEotYdeIGzu/GBK7o3u/thNh7jkU3LGJJOtfyHqqo9mzXrEeb1n9C6s
         4LQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=o6aB0Ex9AvaSRdQ6vkoJ9i51+2eg3ylCo2Ijn5aoYnY=;
        b=NKReeWAwhPdLBH/EE4zn5KFHXMrQYauZ2xBo3BIYWXxRbcDjPVXLYKmHVfbfBQboKR
         GyIF2lsyeEb9tIzaVtjku/LeZC0loyjfBwrULTJn8kevQElkUbJNUlpz01Vtn9+tUnsv
         TnOiBebMV22ehfdzuiZ0rVpSgGoE0CkeCrERkR5D5FSPIqS+ZBeyhH7hZo3T5bk3ZEZT
         gH9yckdMErXld3BGD6OccsWZ0pbV7ddYVAc7vEzjSGcvf8jrU7TAGkjfT+QCDFuyS31J
         myxnRGZesrcAH/ia/q+YD+NNCP4arrpYkj0046jas9YpYSZkDbE9CwQQrXblwN/+Drc9
         FI1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MogvpL07pnwXrKZFsH/KPgrHADCFei7Z6oskC8/TQbdcHBb1XZ1Vn72MHycqr/BgT7
         1GworE+8d/bujoZgzGjAHI0/uwn1WX6CO39yihFZP4JQy1k3S14TKK3VHiLYNZSb6+z5
         PW0HfM1uKF1KY4uq+qjBc5i5wPVGUQPHzGDzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=n4cmeEk3/JMV2ZKZBjhwdPVfVtSsUVqBopOM4A1BJM5NYqWWjnYOpZqWc12613ovYP
         rEFsr0SDEHrxaYKqzuSK/vrkEqG3M0w5Sz9ni3aeQTiGAxv0n91ltejtKmYRkSg5ko/y
         FdqACRXCVWha6oypsZ59FzhF/DqClvN74lQxUEVC2yB+zsVuCijpnTGVXgoRbXZfClES
         E09Lfh73tyMYsUEtqQ9MXzdJOSmzTR5xY+F13U/is6VX5SCFyAotJO9OOpZFkej/oeFW
         o9cIW02umjdXt0TTeNdNsrCO6plC3q1i6PzVyCXXXpCCe3kTIgSaZra2XSpNMwDS9S0F
         LEoA==
X-Forwarded-Encrypted: i=1; AL+hErEk0nhvj/Ws9i/efmksmEWbjhQfdB6ljF/zsRMPzroR4TQC5rkMtaiM8S12ZKObAsaddc4VOBsKQOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uELbvAoBpxKb8MjxNTeR81QxEGhynBmdoY8zg3o1Omne3aAGc6s
	w1Nswr2HYj7qMEpSPr2WJZ5xcl6SX6gOPzuapShFiKhe3oPrqmqG2Xo9G2vXR5A5uNGp0C1oCzO
	jGN/nG5hW8/y9o90rAubT+paPUJm3kdO1B7tEbVuS
X-Gm-Gg: AZFdTZcvqSNKzw/7X2lVF9Hqo6IgLXJvJ+gTiZYFW9ZTV+BQ2ig4RZevW3hkvzy0mSA
	I32cR1+yHnL1xzXB1mvAEUjqEIHI/dLMSD1FHRLitfPkBqqoJojNPR9EgijwFYzIPxIfzLY6rMV
	wXy07amOC91X/q1QgQak89/iC9QV0VgP1rYb9KiFHLEMCuSCCm+jMxiFRXPULPVPZ1+1hcBQwxe
	uo+V3WeNRF3RAeCNVdXArjoS28wt6XO6yQPU0zmYF2qLMyFhs5qagTvudcXs8sIeCkDOV8Ydtkq
	5U1tt2E3ap0H6Ci88vXK0RQyiSbF4pXgDGPkVenYVzfdBzgtjlJa1JjN49xszJIRY9c1KaVzeDp
	56m41yvdhSddrTlLu+wVTFjzGKTDgMhg8HPki6T2zIagGWLVwb4ho7/zeCrHJJuCZg9zVLGFGwh
	u8VVhwgkDQYNIY/5Nc
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
