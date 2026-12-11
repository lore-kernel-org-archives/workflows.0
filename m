Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996789;
	b=L0x5Rxe1pZxBKu+aGHd3H0QNmccsA6VFWEZrVDo1GvdkNfrX2nk4KISKf8Kwuk+TtAuK
	 9qaAm8d/3ywj5xPceKAHuHa79j+dbdOE4PGJugwDYZE1jR3E/PIlgCVktRQCwKmPym/WF
	 SrnOrR9Szb1JecLpUMmVSWx8K1eOXqiqL7qKYFWUcx9EufpOF0z3tzaSbOHH0abtyMAb9
	 9TSNioIH4KihcC7p/vnhoyLJz3rnnYH/+u/rVNs5ztLaDSwhJKwqWabCp/oA6m2FTXEnc
	 3IpJrgfxEmFhJ2qnMuwcEc81C8vqqhnth+PrjCEXFCQgO//xyoAbQzsLVUO7Feo/wYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
	b=yCh7HafDcKHqyGx430LJ42qNDtsbq1ioaPFaxAr7rcOqwOoNW6DSRrFqP3+GNDArnhxe
	 8bk/WFEQuTmDt3pstfCHy+YbE5MLd0T4Y7bMndu5ebgJ3sBB6o7366WaS1gD3Pu/pkxye
	 bdhSjPhl1AxvwFb7Eg8Ns7W+M8yRxtkVqTG8dS7uPGA0397dmop5DYkYO1xh/X6cVR6FJ
	 7pNO4S62HgiPHVKf1XktUpksD226nRRcDIjHJEWkrxaGO/2KwtLJ6pE/2fZSSdRYeilAq
	 rdSyrAqTL/AuwVt8sLxUPxOW7BZ59/tB1h4w3QeYFIC8EGOyIjuCm0rPRKqlPg5YNmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDWuyCWQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17214606A325
	for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 13:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17214606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDWuyCWQ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1983842c88.1
        for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 05:46:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996787; cv=none;
        d=google.com; s=arc-20260327;
        b=fRN10/KxpRhKd739M3cSTwkD+Y0n42csf0o/Cdu/GIxNhn04Gzf/4aTkbTYCtGCxNI
         vzur1PhvOlZQegahLPsepE3mYfKf2vJPF3EHvVklnxR4Cte78YZbKZk/x2EVLcHtesEc
         dERf49fSwNF0f4JU5oDGYHDWz0LodO7vn1U5dcP0mFoUscuff2Kfq9DyjmnWKzgYOXDP
         SIVWGjow1yUwwb2M8b5sMCYHruMS2razx9tu/haH2+H7rAnJr/e8edxTOLXY5l2EUFiH
         SKf06eY336DpWIacqHY0d+lVoGh5N62NmjNeeamZZSvtp04Mzy6g4dqwimH3hfbclDRf
         f3NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        fh=FB4RGk5gMHptmc7/9NsBge5RLRgV4qD6InrLfINKr10=;
        b=KvoDiw/Pdujh3PTzir7VNzaa6GvgjmR5fWIDOdv54LCrcSkXdfexCe55TKO8C4jOzH
         pFLT6r6329utxqUZf12U/FEIdOd3HH30mniJ3NOe/5HfSLssEI+hbYBsL32CUXEHtnEI
         a/sd/GFWIr2ZMFBm8CTSL/ome/TaqP4pdj2F9RwdEDU2OcvwWwxf9GxRJ8dj27gPXKmx
         PHxrQdYhMhh01eIudzHyYdJvahYTCD/A4CEvBF/kDu7E4i13dW0pO9soMvb8SyNOfd4j
         d30SCJBUC3Kt/0H4O5IbNvUtjypDeUifNXbUeLDt9SVHglcgks1noTrV/5tuLE1mEQxb
         3JqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796996787; x=1797601587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=LDWuyCWQcyhYIyU1Jz4x8BF7xLYEE24ceCibIVQaNVmd5cqWmPp+RaVwiUkBqIL6f7
         uR0ub49rUb+TnzOo7Y672UwCpiUPXYvB6kux1OUyrcnL10WqbkqYqXm8+Nq51tvciNaA
         kkSyimFCKY9ALUUBrprPlKA4pYee5diKr6y+OyF9XrhU4MSDLJa6ce0SnQl52TPaA5M9
         aQ18PJE6RpFZoWiBCksR9UyJY1K2/HOgdscZ/Pq2/9xuM7UMmrVh8WCi4gGZMD0hv1P2
         f6Ma1HlcruOfVMZIrOOwCOXwkrlrUEUKdl106KlioGkMlMdVZo/gDnZrgtOmgR97NU+5
         wC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996787; x=1797601587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=VTvzFOlEb8Cp45Jor+SVNfOSkX3jHhotgEWaisHAzRCWWeXXH2IjY/V2Vd/D4X3V7F
         zaxdCCkfHoGtKx3qn7yksTDYPOJexJT8LJiedV1xNDx2us4bg2cmsLCD+LfkbP15OMtz
         +FlG+au7cNjL3vhNLLToMu2ERkc5Ix5NetuIn3lMinVvGENq/gbDKz5oJ1wJjeB7batX
         HHv1ouy2W+7s9EThu1xgPH6nYojdE0VWYOrjXt9rVDA6E0yXPvTEdC36M+96gCWrpCcG
         Nu6du7x9+SV735Llu8wBXlN3Ubl6aX5yFn8Z9/8Ns0JjPNoxD2KhxKVIsMdk0ZnMxa8X
         zQgQ==
X-Forwarded-Encrypted: i=1; AL+hErEzsmBxV3adGL4YGwRn+2vUWCMDWlNVyEU+7x/8zd24Ua+jebNnrk6Wl6/0SB4emjip4qXpBvV762A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TtsTATr+2LoIO5j822li5ka7sWtSMfS0hXYV114wKuXG/MXQu
	J2hW6GtKI2BL0BX3uKmGK6A2dJLig41iyD4FJvt3OuCLJBjzGyOOuFvemr8WFvpqcIV8jEAWf/E
	aDWyKf2hU9ytZc/bbghb0UMtKujFvDpyLSEsfPPiY
X-Gm-Gg: AZFdTZf+bMaGp+CMedYQjs4kdV6eVIa5mQ+8ui/v0visgt7VMMv2JlgzloXAJ12eLXK
	4TrELJPqMNIrXRcg57W97iYsiQcANdeyKV+avB26TC4yZL6Q7dJvgx3eRDi625Hl5LIjvsV1a0A
	KL326shj9AvZkPz9qqiH5x8MwC/XXoy2UhTgcyEji+PpAxPuMzABBRUoPVMTNft63sxyNAsCNdJ
	1kxv1jF8JM4WPJgpGlzis/3QymbtKKYB4Eo3BLx/2DjXZ28O2oC5/yfmOPb6zW3Srvv/4L6i0yL
	FBdtUCbe4pM+3yJr8TsPscqaLMb0Cw/fABOgsiHvqV9tf928dAw87vDea/esZqwNVXdmig3+OSo
	tJiJdRv8S2OSG6mQ+UFLBsyXISzNW9UxAF2jFF+jA6IHcjZhrx6nuQuwqrbMBYc/ROToep1F/bo
	rr4iOZDu1+0eEg
X-Received: by 2002:a05:7022:5f07:b0:1b5:b9a4:803a with SMTP id
 a92af1059eb24-1b614de58b2mr2060042c88.26.1796996785958; Fri, 11 Dec 2026
 05:46:25 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-6-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-6-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 14:45:48 +0100
X-Gm-Features: Aa3M54ps5wK_ZCXcahpJFlbo3pbRkjC_CyNthRpN7C7HVWc2HnQMeIEgm1HCyHE
Message-ID: <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mm/page_ext: allocate page extensions early for SPARSEMEM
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

> --- a/mm/mm_init.c
> +++ b/mm/mm_init.c
> @@ -2705,10 +2705,6 @@ void __init mm_core_init(void)
>         build_all_zonelists(NULL);
>         page_alloc_init_cpuhp();
>         alloc_tag_sec_init();
> -       /*
> -        * page_ext requires contiguous pages,
> -        * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
> -        */
We probably need a comment here noting that page_ext_alloc() must run
before kmsan_init_shadow() and memblock_free_all()
Otherwise KMSAN will silently lose per-page metadata if someone
reorders this later.

This patch also obsoletes some comments:
https://elixir.bootlin.com/linux/v7.3.4/source/mm/page_ext.c#L55
(boot-time SPARSEMEM page_ext is now allocated early, before
memblock_free_all())
https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/page_ext.h#L14
(@offset is now computed in page_ext_alloc())
https://elixir.bootlin.com/linux/v7.3.4/source/mm/mm_init.c#L2683
(page_ext_init() no longer allocates tables via vmalloc)


>
> -static void *__meminit alloc_page_ext(size_t size, int nid)
> +static __ref void *alloc_page_ext(size_t size, int nid)
>  {
>         void *addr;
>
> +       if (!slab_is_available()) {
> +               addr = memblock_alloc_try_nid(size, PAGE_SIZE, __pa(MAX_DMA_ADDRESS),
> +                                             MEMBLOCK_ALLOC_ACCESSIBLE, nid);

This now runs before kmemleak_init(), so MEMBLOCK_ALLOC_ACCESSIBLE
calls kmemleak_alloc_phys() for every 128 MiB section and takes an
entry from kmemleak's static mem_pool (default 16000 entries).

On a machine with ~2 TiB of RAM, that is enough to exhaust the pool
and disable kmemleak permanently.
I think we should use MEMBLOCK_ALLOC_NOLEAKTRACE here (matching
memmap_alloc() in mm/mm_init.c) and drop kmemleak_free_part_phys() in
free_page_ext().


> +               if (addr)
> +                       memmap_boot_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> +               return addr;
> +       }
> +
>         addr = vzalloc_node(size, nid);
>         if (addr)
>                 memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> @@ -309,7 +305,7 @@ static int __meminit init_section_page_ext(unsigned long pfn, int nid)
>         if (section->page_ext)
>                 return 0;
>
> -       table_size = page_ext_size * PAGES_PER_SECTION;
> +       table_size = PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
>         base = alloc_page_ext(table_size, nid);

We are unconditionally calling kmemleak_not_leak(base) right below.
If we go with MEMBLOCK_ALLOC_NOLEAKTRACE above, we won't need it for
`base` allocated in alloc_page_ext() on the memblock_alloc_try_nid()
path - only on the vzalloc_node() path.
