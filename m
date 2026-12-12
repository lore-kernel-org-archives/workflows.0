Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055844;
	b=qUsoCHzMFyY+zUQaXGyU5p2wE7jRxKxZzejvO8+BfV1UfSrPGNCboDLg4o5KyKcbtHO5
	 wg07W2cIQRrZsMX0Eieznuf0vzlGhqkoiwsWzStrU5Lv7XITZhGQQkmvyTVh36F0eMRu/
	 a6BcKRI65116Whu6rpekqIjQWVqY044GZYVrKvZ9yIQPAeU32B07dWx5ZeIGsp+ghtIB3
	 BXz/DZHR6NSq+jMEmogmnxWSlOS3eKPUF5YJkdtRaLr839YdDrVdO0LTP9cMuK4/yis3s
	 rONcYitSNiW3Nawf3syFN1bYYdcQ2ZYbp4wmzUg9ZJ7oPBU0OpFhAqmVYO23LIXB0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055844;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=WSbKwPWm2JigJERgEhDnf9dYpxh5SwixMTmo7UYVrtA=;
	b=PL7cZ5oi30J+467BIXFAPJqVfp4ZcFVzVx83WWxaAPRXmLJkIl9v9BJ5EsZQwVJXYfhP
	 s3fMjCc+NhxHnYGwGjIV59QQQZPfD/poZxLv5sZ48gZw3cPv5IGq9Oo78v0W6hhQHSZ/K
	 1yxsKwfknn++wF49sOv8ln2zcf/SNek7cdRdhqZQ4T1hrC+IPqnxZuLjeneBgQQ2GNVj7
	 Q9LBihc/7oPkrALHePm/IBoiHxA5IU5R2vtsoW5Rofg7uv4P7rKcz7QqnskIKCFTBI1su
	 8XLY6BNUhU13n95PXHZNZVu7HLBr3OAtUnMgxtjb728BTz9iAguPSaXCToQnHXh7gEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="a/wnIMqg";
	arc=none smtp.remote-ip=95.215.58.49
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A7A606A31A
	for <workflows@vger.kernel.org>; Sat, 12 Dec 2026 06:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a/wnIMqg
X-Envelope-To: workflows@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9fvqR3xqC1aZHtQIyuKE8luNCAQPWPO2RdLzTY407pw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797055841; v=1; x=1797660641;
 b=a/wnIMqgqJpNoFZ1engHLQHPIVzo8Ja4AQvZZgTSl+tM6MRRBedVV620bhX1NNVzD8AtqBrg
 eaBT+BicnFkKJ1zM0oxO3mWtuoCGo3CtKUYDquXDcaqT//KYC8NwpdfP2BI3uJzfTA60e9clyPF
 ELn++2glN/Wz1hUUvxcrjHl8=
X-Envelope-To: workflows@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9607f9e3479d37ca;
	Sat, 12 Dec 2026 06:10:40 +0000
X-Mizu-Trace-ID: 9607f9e3479d37ca
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 7/7] kmsan: fix metadata loss during HugeTLB struct
 page reinitialization
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
Date: Sat, 12 Dec 2026 14:10:15 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1B4AA1B9-058F-4BA2-AF81-4616F36673BA@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-8-songmuchun@bytedance.com>
 <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 23:07, Alexander Potapenko <glider@google.com> =
wrote:
>=20
> On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song =
<songmuchun@bytedance.com> wrote:
>>=20
>> KMSAN stores each page's shadow and origin pointers in struct page.
>> Boot-time gigantic HugeTLB pages are reinitialized after
>> kmsan_init_shadow() installs these pointers, dropping the mappings =
and
>> leaving the allocated metadata pages unreachable.
>>=20
>> Move the pointers to page_ext, whose boot-time storage is available
>> before kmsan_init_shadow() and survives struct page reinitialization.
>> Use the inline unchecked lookup under notrace preemption so metadata
>> lookup cannot recurse through instrumented hooks.
>>=20
>> This shrinks struct page from 80 to 64 bytes on x86-64 KMSAN builds,
>> making its size a power of two and allowing HugeTLB Vmemmap =
Optimization
>> with KMSAN.
>=20
> I haven't managed to reproduce it yet, but enabling HVO might break =
KMSAN.
> KMSAN assumes that every block returned by alloc_pages(order) has
> contiguous shadow and origin: kmsan_alloc_page() only looks up
> metadata for the first page and memsets PAGE_SIZE << order bytes from
> there.
>=20
> HVO frees memblock-allocated boot vmemmap pages into the buddy
> allocator via free_reserved_page(). Their metadata comes from
> kmsan_init_alloc_meta_for_range() and is separate from the metadata of
> neighboring free memory, so if those pages merge across a
> memblock-reserved/free boundary into a higher-order block, a
> subsequent high-order allocation can overwrite unrelated memory past
> the end of shadow/origin.
>=20
> Can you please keep HVO disabled under CONFIG_KMSAN (e.g.
> !IS_ENABLED(CONFIG_KMSAN) in vmemmap-optimization.h or "depends on
> !KMSAN" in Kconfig), and drop the HVO sentence from the changelog and

I'll go with the latter to fix this issue. Thanks for the review.

> cover letter? Making KMSAN and HVO play together can be done as a
> separate series.
>=20
>>=20
>> Fixes: fde1c4ecf916 ("mm: hugetlb: skip initialization of gigantic =
tail struct pages if freed by HVO")
>=20
> Will this work if other patches in the series do not have the Fixes: =
tag?

I just want to point out that this patch does fix the issue, but it does =
depend
on a few earlier patches. I don't think this is a serious issue. Since =
KMSAN is a
debug tool, I didn't add CC stable, and it probably won't be backported =
on the MM
side.

>=20
>=20
>> diff --git a/Documentation/dev-tools/kmsan.rst =
b/Documentation/dev-tools/kmsan.rst
>> index 0dc668b183f6..5330d21d141d 100644
>> --- a/Documentation/dev-tools/kmsan.rst
>> +++ b/Documentation/dev-tools/kmsan.rst
>> @@ -376,13 +376,11 @@ Metadata allocation
>>=20
>> There are several places in the kernel for which the metadata is =
stored.
>>=20
>> -1. Each ``struct page`` instance contains two pointers to its shadow =
and
>> -origin pages::
>> +1. Each page frame has a corresponding ``struct page_metadata`` =
entry containing
>> +two pointers to its shadow and origin pages::
>=20
> Please mention somewhere that page_metadata is stored in page_ext.

OK.

>=20
>=20
>>        unsigned long *_pp =3D (void *)page;
>>=20
>> -        /* Check that struct page is either 56, 64, 72, 80, 88 or 96 =
bytes */
>> +       /* Check that struct page is either 56, 64, 72 or 80 bytes */
>=20
> Nit: Should this go to the patch description?

Although I'd love to, Andrew just told me that this series has already =
entered the
stable branch. Therefore, I won't respin this series; I'll send out a =
separate cleanup
series instead. If we do that, we won't be able to update the commit =
message anymore.

>=20
>=20
>> +struct page_ext_operations kmsan_ops =3D {
>> +       .size   =3D sizeof(struct page_metadata),
>> +       .need   =3D need_page_metadata,
>> +};
>=20
> Nit: perhaps name it page_kmsan_ops to match other page_ext clients?

Make sense.

Thanks,
Muchun


