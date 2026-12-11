Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001710;
	b=jSMFHyntAVYR2a0gjmFM1AbuGR+HBuROAw50NKz/eZpsPnV8aYNQ5gm1XXFfJE4a4XXj
	 oR0GaOmTo/Lc3ftPRpVcAKlYPeaFjvliod88bJy7SKu8RjfFagQbilsvn1lpiIY+cmZek
	 sK/sqwLuAs2W4hdFYHIUKCsktiQ7N2vXB5YiXPiho4vDI1l8ypAqq9EjX3V6wyhRu5rOf
	 mfTEowmp5k7qGWIzWox8cQR5dPVnTJA6vGfq6h3KHCkxhDMcGmm0WdzAvKtQz7Dr0LO6H
	 Rk8QhjzhYz8g4KSPeshe/5tweQzEZ74JMOKf3V5nYvyMYG3/B2ltd8EH5NKydxnVm8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
	b=YIuxrGjooG/HBmwtXuXnMbV7Q+4XzQSDydXyFvYI/N3zEzmChwG2V5aDDwIt0iZ2QmAV
	 grYCvXutu8nkgA6Rv1vFPiNmMXI4+dz/5hfiBaOu7xQFKv75M7a2hu+BJxjyflqYyD/OZ
	 rf/0XjxykSSfMsDVIHwZf+MdqpGdvVLym9qJueFJX9LW0Q5hxgGVOd4u3GSpfyGk/JoNg
	 IE8pj15AFmEu8+tcoTXNx7Tt5WoZisLJNcaoqrpDCpJF65P2Bk8t0t0/op1rS5trKV6MC
	 A3GjzoEAdI0M6iB5ffY1pEf0qoBpBgLKF8LkV+heUlLMgqqQQnMwR1L+9Wdl997eyHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAlORkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ADD606A31D
	for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 15:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ADD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAlORkP
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so1660998c88.0
        for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 07:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001709; cv=none;
        d=google.com; s=arc-20260327;
        b=hEXPHH10FZF4fQuzrGne0wD4R5mxCF5iiGKAmk3TcV7HF33QX4jHT6fuL8yKMkY4Pc
         6ez7mxjkKJNpZezSUH++JrKgLu7JzBZGuJTxVRA4KMIpsHq8oSIa8rulLtDFxguifZfA
         YIavZzNPLGn1ebEjjYxaCbiopC7jd1YGGuQDz0qHwUayPzeXXO4xwb/CMagIpFCS42Pc
         wYZHXrdViPwxu5pQp1JA31f+kDfQxr0vbAaOz1EtwacXJ/TSZC/kiqE1HKaOyFt9E6xu
         Lx+ij1in8SWhr++xWwpssnZmWz6XIcPeRiZrEmCsz9F2uWXkS4FghMfVrKuALAaYlb4u
         ZBiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        fh=DLU4/y+uS7RhqRNyMMjGEAbiG8dK7l7m0QeS9UC4C88=;
        b=k0oJ6MadTluey7OveOONCK3lTaRGNMnzNjVuCmSNbgl5jE3S3ucbdXlLbvyV8FFrHZ
         sD9Pw+LH9k2duyhxxZXjbDUh8kAnTCowzn2+U7VS0lot1cmFFkYU1xt6Zj7s8h9HTumM
         qDAJdahWPWrg99HgaCTx66+w3dOQ/YthR6wWfiKdpDuNIQ7lHas521zW9xfJ8mpb/0PJ
         3MzSXvH+HGXSrOpixhXg5CXs6RA3Hqm0/u96xJLtrxhabLPvPyUcOgaK/a7UzEgx6ekV
         qjnc1NOpu4KrlpT4F9lhjpfOuHGCVh5tZoaegRbok1i/UgkOX2YpOQ/Q3pijL5P/bh2f
         8raQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797001709; x=1797606509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=MkAlORkPoKmDZ4C51K/oURutDv8F/v/7/bSFioSvgaWwlBjzbpaFFEUO42jyYbp9bF
         AFxU/CFzdTduIMI77djpwsNcFCY9cQuacUOR8DIPskAsa9XiwPxcVvcmqtS4insQrZXs
         twIGDPvQ2St+570z6jhCYgEE0vH0NzZ/sMmj2Prqz7wao9wD+peuGzsMk7UJZQtptZSm
         eEw3bZ/H9Uv7uEmuK5AfRQjWanMu93OJGPeEmAVbSb8D6wnlwfK9/dEuMWwtGA8SitJl
         TKo2aysODf4RBMRurVa3PdcyzB7P19TFyq58oh+taFGThdCZ5lBGpmeVYbgMlokTnxNc
         xtZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001709; x=1797606509;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=QlDD1ioxefR+RU/6K2DTJKfUryLnpbDNwbW4GE+A6X/nCrCNJCbafnlIo1Y03eMUC6
         I11NaZQAkNu153rIutH/0HKqaAunSJncqCV78s9M5wG5RoDoI6B83DlHcYTZzP/XIffv
         dtgq+UzIQLeJ7Ht29BQQFUP7UyDSZIMGh4xxgZTog79Rqkm6kNaLMBo9PzXcHoPRVXfM
         HG9RE3gqv3H4IwOEcgoWxOH6imSsDNzbWV0lXZ9CAXCI0hMmoSkT9+sBKaTJZ3YpVmgQ
         F8PB2iMuuPzuTxfgzSpubGNHKhniDdESrxt5CzGK+wwZD0im+led42P3zkUdJlNykLEH
         PTXw==
X-Forwarded-Encrypted: i=1; AL+hErEKL0wmxc8QitUVZGdN0+upocmWDtncX0NWFLdD9NZlQRt2RkW7VcXUHUwDirvjFSQHLeTdtbmB5Ag=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kCfRZ7UVDBuotiZdyrgWsd6txRbpvYIAzwYdYgPkZjdZNVkg3
	/NEMk9yKu+2tkGgt8LwuPWDZrrCUFokbKyjtQmDvH7MnDcnJOZFfi76tg8zqxw+KirxWYb1A+tD
	oIgZ63UJy89jU8t9TTcTy9BV1G/BvrLZK1Ivgecrq
X-Gm-Gg: AZFdTZcitC3UOOSODP/h0xJF9h6q7Z/TvCfQHyHwTRhlgoghFxfoTDsOaP0KuKp0bnw
	gP999gRNJkLjQ3mqtgowFbYUEZi9O907SVQR2bGiQxoS9IdLV/j5GNISzVGWlNPtx7yOtxfxbCe
	LAGCkYFkUybdiP0al+ib/kAh18Rt2aFzesTI5M3FC1GrzHryuDDfKtqmEst5Wvt8gfgkBOK8zXG
	pymSrudtGkntMmT4yowFq/SVhZ7L9NPPCowMZVjBgnfjR9DPJENGwFi+nS7cYOCMzGjCU/2yamS
	VWwRmbUP+CzIZBPfYecgOyU+tf28//CZqQZTtM/YNwQgPFEZzc8DWffpTAvT0yeIMi+Wq0P9laE
	17pw0UYmF7NPSFT+w++cehOjv9TrOVPv3LrAMC8umTO27sq+xKTE+MNkCi5QZ2nQWYRppnNHWZd
	z+Useoc+p+4dsASQ==
X-Received: by 2002:a05:701b:424f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b614ea1e45mr2595603c88.16.1797001708596; Fri, 11 Dec 2026
 07:08:28 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-8-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-8-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:07:51 +0100
X-Gm-Features: Aa3M54rZ_1OoxIk9tHfX8pE5_d8JKnLLWeVFzYDyfsWKTtI8JLoBKj5QoEkCVfQ
Message-ID: <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] kmsan: fix metadata loss during HugeTLB struct
 page reinitialization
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
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> KMSAN stores each page's shadow and origin pointers in struct page.
> Boot-time gigantic HugeTLB pages are reinitialized after
> kmsan_init_shadow() installs these pointers, dropping the mappings and
> leaving the allocated metadata pages unreachable.
>
> Move the pointers to page_ext, whose boot-time storage is available
> before kmsan_init_shadow() and survives struct page reinitialization.
> Use the inline unchecked lookup under notrace preemption so metadata
> lookup cannot recurse through instrumented hooks.
>
> This shrinks struct page from 80 to 64 bytes on x86-64 KMSAN builds,
> making its size a power of two and allowing HugeTLB Vmemmap Optimization
> with KMSAN.

I haven't managed to reproduce it yet, but enabling HVO might break KMSAN.
KMSAN assumes that every block returned by alloc_pages(order) has
contiguous shadow and origin: kmsan_alloc_page() only looks up
metadata for the first page and memsets PAGE_SIZE << order bytes from
there.

HVO frees memblock-allocated boot vmemmap pages into the buddy
allocator via free_reserved_page(). Their metadata comes from
kmsan_init_alloc_meta_for_range() and is separate from the metadata of
neighboring free memory, so if those pages merge across a
memblock-reserved/free boundary into a higher-order block, a
subsequent high-order allocation can overwrite unrelated memory past
the end of shadow/origin.

Can you please keep HVO disabled under CONFIG_KMSAN (e.g.
!IS_ENABLED(CONFIG_KMSAN) in vmemmap-optimization.h or "depends on
!KMSAN" in Kconfig), and drop the HVO sentence from the changelog and
cover letter? Making KMSAN and HVO play together can be done as a
separate series.

>
> Fixes: fde1c4ecf916 ("mm: hugetlb: skip initialization of gigantic tail s=
truct pages if freed by HVO")

Will this work if other patches in the series do not have the Fixes: tag?


> diff --git a/Documentation/dev-tools/kmsan.rst b/Documentation/dev-tools/=
kmsan.rst
> index 0dc668b183f6..5330d21d141d 100644
> --- a/Documentation/dev-tools/kmsan.rst
> +++ b/Documentation/dev-tools/kmsan.rst
> @@ -376,13 +376,11 @@ Metadata allocation
>
>  There are several places in the kernel for which the metadata is stored.
>
> -1. Each ``struct page`` instance contains two pointers to its shadow and
> -origin pages::
> +1. Each page frame has a corresponding ``struct page_metadata`` entry co=
ntaining
> +two pointers to its shadow and origin pages::

Please mention somewhere that page_metadata is stored in page_ext.


>         unsigned long *_pp =3D (void *)page;
>
> -        /* Check that struct page is either 56, 64, 72, 80, 88 or 96 byt=
es */
> +       /* Check that struct page is either 56, 64, 72 or 80 bytes */

Nit: Should this go to the patch description?


> +struct page_ext_operations kmsan_ops =3D {
> +       .size   =3D sizeof(struct page_metadata),
> +       .need   =3D need_page_metadata,
> +};

Nit: perhaps name it page_kmsan_ops to match other page_ext clients?
