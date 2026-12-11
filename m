Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989433;
	b=V/Qd1vlcI0ishjr62PxUGV3AitrcwQlxXauP4SB+ev7P8/DuEG6EcLP9N8pl0ld2mxgI
	 h8cgdxFxGegveDR2Q/CRBCktzBIs/TUfCCkCmy2G2RwOTm3Z1g/UB6pgjiVHk7vBfs+p2
	 xlo8rM9W/uWc1HL5x914SM/qJo3Ya4JK7/0giz/2OJHF5lpTN3DhnLWiYclDKptaATutr
	 m33VgE9wzaz0xRL7WjL+Ad0kk5mCXokU2dp0b0/S7buFIbuXssRHMKPvJPLR/wtihadI8
	 FV9bbhANMHGyCMgWgBerMTspMSdgzBFff9nBgLrLhD5rBPvyHyvM1uICIyDNcySdaXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
	b=4p6K8Mh/Wx0YlGGhTTEInpsh3oRsloirL59LsA1j36BAYjytB3E6l5zvqTm0loGqYYtP
	 K+ihekgKQTmeZkAw1T0ssI5+8uL5GpiWr7bnV/CYNORMgngEBXuT0eJYOE/5STTXoVU6C
	 i6pM6PJW9kr275A9/TVCrfVU2PKjpWAsrxpy48ztjgxUCGgq3HXlUajjvazeTj5P1VZQ7
	 uzW3PpzQrDIzatdS3m/j8WVcJ/ogyZAY5ZLzmKnnYI5P6XbXIkUROaDzRQsYLXGx1P2+B
	 DanfRz4U8F03NkhyBr5vAkWj291gh0/aCg4gF1Ejrn0a1A9dzLZ5rmgcgFiag37xiiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ap6HSJNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DCE606A325
	for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 11:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DCE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ap6HSJNt
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1770770c88.1
        for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 03:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989432; cv=none;
        d=google.com; s=arc-20260327;
        b=QyL7L6aU0D9JRdwioibodcJEirZ4uy6sZL2s+mmLyE5vjPSzpLbc8ZaayoTj0z1aA9
         A5qAagSDifTOCv19bpCYeX8bt/0GvRtwsGvCnWqPXE5dJrg1qII77/m0SPpPsl85K7K2
         4xyrUx9ywywNTroJUZ6JWcTzJPS1/V7D8fLsOdyQGNRWUPEul3PlUd8sIQALzWCv1NUF
         GWNqa8LHkWhjvkbJSSeRRlU0YqKi0ZPPA5bfgnjvvyL8PurMaJ/XtIHHHU18kv3Riphf
         4XKmS49w0O6v6A6D19btdAmUYlzh7QvyJeI7svw0f5HsPiDr4sL2vgt4DotlBmblIhKQ
         pUnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        fh=/7nup9M0LBccqL3sBGhwSuB5+CsaDTHOJEXdTEz/sGA=;
        b=N/RKcNuxZgLhZ1fdfe6sTTsC6e08sOGZwUZczz+pWmEXqq7Ixb/zkYYzo2Uy+34SUF
         qD1zNNBXpVfHJFuUiEwyFgKW+R2mdzm9R6Z26HgmhN8pzm80nmG+ycO3+u/rErF6jDHs
         xTcqh/D0OEZ5rq7o/ZVkZXw6eQj7G9rY8uWoV1Im5s8D4w3IBIko+lPU9I6WUL6jSwFx
         AIBLXPmnO3LKCeazEr+lND8fd0NNUEZlcyKKKbvZtahdjsVZJ3vl6DQB6ErmdbSH29zN
         VLLbkrcgCamz4+Pg/hw63D/6+LSZvNjnV3vZQnZKdTlLzP5n4bE4rfnJsZ5lxWplAwu7
         i8Xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796989432; x=1797594232; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=Ap6HSJNtlxzytiZYBshkfClN8Vi+yahEcjU7lCprc90uDOHAyxua5TDxqJ4O4n9iDs
         HifWyrLRFhBAn9nATKldNqoGmwux8JU5jsqt2P6vWHZqG0T769Crdso1nc3OK5kEXSn1
         txR9+/71BJ+ed6z6cMnIit9K4UkXZfY3hktbI3y7YswXo/9eIHhxN1DCSwlo4BsAPdfP
         jMHM8ehmDhcH4vfRUryUTqay/TOgrU5T38Jai1cbnkPDYPXLQWaAiMYvxN/MiGDFpsRa
         IoAt3cPBj6QCwxOajXgL1fc78ab+9EZftCNsho21+YnxkQH/ePJaMqgQzIDXF8c5xOzr
         nv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989432; x=1797594232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=Ps8H+Pya9OVQ8caPFOJ3zValxCzPs6s5qc9rPwxICH4T+BbeE20CmmDhWoMAV32on7
         NWBi3HaPEt6CexUaOzK6ZX/XDkDkISH4VMFLi1koGTu2ey9CLEQQ5A1e8dOiRNMDUHwk
         ei4oINGeUvDmc+8Q4ixkmwsgMR5c2tQA8Lt3OwPTFMZKaaTTT+imMim738rgAxSf+9C1
         qB/uNdcCWSHAsQFDtBpJVAncgw2ygjdL3+3+fYotwPvLQMpdsX9WVJ03cotdT68O8PcS
         pTTMFcsSu5/Xi/gVRUKslaEAIKGrYP1iVBDVfcGLQhqwgxKnwTZtXGlKBro/aHw//TUu
         Y+7g==
X-Forwarded-Encrypted: i=1; AL+hErGkOHeob84DfBbJxDi2zxOdfnn2Blsm2skj0Ca6KadCym/fCu5p5sgO5WqfYfsF+BDmrll8yETOySo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qKa5u4gdIFMgId35qrZb/BkL8qmHd/3SbaSZMEBnokhFafvvh
	2kkOhdPnqEz3ssSDBotVBvq5m0HQtbnp6J/e7qDS+e4poFpyDG2xC2r8ebHGrT74xLt5PhSYKcw
	oZ7NfPTQCesNiQyBqmrCU2iCNGB+iNG8Hc0Eplx4J
X-Gm-Gg: AZFdTZdu7l9wa2/tHeGbYm+pi4PMbH9JozFR9FCNlW8mET/cuA8GK9SGLGKlN27zl2S
	sL3qiICWfKFdggA8XhAhmTM5WM0bxOEdhFs0saN9rtFz0fkBhDUQwBcZrpEWtdZVDuQiENQ4Osy
	U0nDU36L+VfwrowxWKmJLj/o7WrY911YbaeJdbk1uuXD0gwNAkDUeRfvr7ITTyef5vstGAiLY27
	sxBCCxhHfvdgI1jge9u/YwNJhSu6c9MMHTDRI7q0BGtcM9jvRs01tEJyaWy1Z3Na/je4rAkNKXr
	sbt8BRl+a1Pr9lR9t4mcxOE2y107dAcjEv3Y3ztR5vnK+kW6mUhgQ3jzn7GWqX/wOAkR4GxPiIU
	Qav2ZZzJrF4erPjd0Q+skL5LtHDyXItej3jMkEvStzMuDUIvnGeMl5RBhzZIgRyDb+aAL+ZECuE
	f8LolGNUZDx+ie/asrRZIoEHsGRydeaEOhGA==
X-Received: by 2002:a05:701b:2903:b0:144:eaa7:2763 with SMTP id
 a92af1059eb24-1b614db9501mr2063564c88.16.1796989430967; Fri, 11 Dec 2026
 03:43:50 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-2-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-2-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 12:43:14 +0100
X-Gm-Features: Aa3M54pdyqWe3u9mW3OADFyMfS2-mHoUSRciKgBR3HdZhkvAoKZVYVA3rQC-t0o
Message-ID: <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
Subject: Re: [PATCH v3 1/7] kmsan: encapsulate per-page metadata access
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

> No functional change is intended.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>
(feel free to only fix the nits if you respin a v4)

>
> +static __always_inline
> +struct shadow_origin_ptr __kmsan_get_metadata(void *address, unsigned int mask)

Nit: Can this be named kmsan_internal_get_metadata() instead?

> +{
> +       struct shadow_origin_ptr ret = {};
> +       struct page_metadata meta;
> +       struct page *page;
> +       u64 addr = (u64)address;
> +       u64 origin_addr = ALIGN_DOWN(addr, KMSAN_ORIGIN_SIZE);
> +
> +       if (kmsan_internal_is_vmalloc_addr(address) ||
> +           kmsan_internal_is_module_addr(address)) {
> +               if (mask & KMSAN_META_MASK_SHADOW)
> +                       ret.shadow = (void *)vmalloc_meta(address, KMSAN_META_SHADOW);
> +               if (mask & KMSAN_META_MASK_ORIGIN)
> +                       ret.origin = (void *)vmalloc_meta((void *)origin_addr,
> +                                                         KMSAN_META_ORIGIN);
> +               return ret;
> +       }
> +
> +       if (mask & KMSAN_META_MASK_SHADOW) {
> +               ret.shadow = arch_kmsan_get_meta_or_null(address, KMSAN_META_SHADOW);
> +               if (!ret.shadow)
> +                       goto lookup_page;

Nit: Can you please add a comment here that we assume
arch_kmsan_get_meta_or_null() always returns either both shadow and
origin or neither?

Alex
