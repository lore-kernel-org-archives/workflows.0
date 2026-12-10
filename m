Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892497;
	b=SFaO0+vC08OMzW64gSpwaw7cqJFkFvcuaPMun8fZWqC0fjhiFwpbwCxNacikimKPQ3qy
	 U0LGFdEtJ8rUkgsdHoli4jivb0dlAxcu909qwSjDVqiGv1FtcwPsQX976XL+FFM71HAeY
	 y0PkjU+WV13XWa54dTWjFkJLV8YMHCjF6yvDguMhoS1sblmjLGet/ZTQ5mhGvc0qMJnC8
	 kuartWcn/3wajVs/TD5tvNusi2VMD1bPkrOtopDnoK12DTW5yP0GOb37lZOfJb+uwI2QB
	 49PGk7r1gY+/Goxts5TRf2aOWWc36e4bkXSHWFQCFjrmGL7jw/qA+9V7aHeqYS+GVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892497;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CK/aqdK3Dq6RusXZGbD/iRdKa7+BS3vM39aLBhck7pc=;
	b=Z12sLKoPSbl58WMye36at55STo2frgk+qwQY3PZtBQgV8juh0sU2aqQTB9T055AzLrLj
	 hJtgGmHPFVR8tTqYQ9Oty3IdUsAgzDsL7hPCd/03t4sIZ/olI29YHt7ArVsJxn1PbTZcg
	 S3gugDjJyf8yPdIoTraGG5UI5Ywpg6G+l7tzjAj5xcIhg/Cnn9A/maiEeiUjHcVwZB/aM
	 YTxsXhCIK6rn+mkCCmq5G1i18nt3E5WOXlWPhYwSbuRJj8rb31mpDzUiooTRDmpxxqsXJ
	 jMnYxPqYFQl0MxFBc0TlUXSL3XpeH7M9zkLP0N5uKO1pCXpSUxCrNZ60HJS4fHFgGKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YJ7pHAC4;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BC3606A31A;
	Thu, 10 Dec 2026 08:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YJ7pHAC4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=CK/aqdK3Dq6RusXZGbD/iRdKa7+BS3vM39aLBhck7pc=;
	b=YJ7pHAC4Uzjc49TgeV5GPJMaXayJ3maD4gCdFXi3Igc0ulxxW+vBFBI7sap2qd
	7vVeuxCmvSP8wOQ43/oKdxkCr9V6sQa6QbfZSX8Hl1zFBi+B7XwCa75Ub6lz7Guo
	hkjvROOn0Zfa40ygJ2WvwzFhx9xBGfI6RHPmdQEYv6nLk=
Message-ID: <6f499121-d5ac-4e4e-b34d-aa0fe6aa4461@163.com>
Date: Thu, 10 Dec 2026 16:47:31 +0800
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] checkpatch: fix documented location of the BIT() macro
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: dwaipayanray1@gmail.com, lukas.bulwahn@gmail.com, corbet@lwn.net,
 joe@perches.com, skhan@linuxfoundation.org, rdunlap@infradead.org,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 Nianlei Jiang <nl@viewing.cc>
References: <20261210063256.1832615-1-18255117159@163.com>
 <20261210082338.GA1656552@killaraus.ideasonboard.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261210082338.GA1656552@killaraus.ideasonboard.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDXnqUkZxprCwzaKw--.300S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWkGF1rGrWUGFWUWw4Durg_yoW5Jr17pF
	WkZFySyFy5Kr13K3sFq3W2gry7A3yDWF4jgFyjgFyFgF9xXFnaqFWakr4Yga1kX34rCa17
	ZF1Ig3WrKayjvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5DGOUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wVE52saZyUhNQAA3q



On 12/10/26 16:23, Laurent Pinchart wrote:
> On Thu, Dec 10, 2026 at 02:32:56PM +0800, Hans Zhang wrote:
>> Since commit 3945ff37d2f48 ("linux/bits.h: Extract common header for
>> vDSO"), the BIT() macro is defined in include/vdso/bits.h rather than
>> include/linux/bits.h, and its definition uses UL(1) instead of 1UL.
>>
>> Update the BIT_MACRO entry in checkpatch.rst to reference the correct
>> header and the current definition.
>>
>> Co-developed-by: Nianlei Jiang <nl@viewing.cc>
>> Signed-off-by: Nianlei Jiang <nl@viewing.cc>
>> Signed-off-by: Hans Zhang <18255117159@163.com>
>> ---
>>   Documentation/dev-tools/checkpatch.rst | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-tools/checkpatch.rst
>> index 6139a08c34cd8..f8813ba7dbbf3 100644
>> --- a/Documentation/dev-tools/checkpatch.rst
>> +++ b/Documentation/dev-tools/checkpatch.rst
>> @@ -794,9 +794,9 @@ Macros, Attributes and Symbols
>>   
>>     **BIT_MACRO**
>>       Defines like: 1 << <digit> could be BIT(digit).
>> -    The BIT() macro is defined via include/linux/bits.h::
>> +    The BIT() macro is defined via include/vdso/bits.h::
> 
> That doesn't seem like a good idea.

Hello Laurent,

Thanks for the review.

You're right — include/linux/bits.h is the header kernel code should
include; include/vdso/bits.h is only an internal detail of the vDSO
split and shouldn't be included directly. I'll keep the documentation
pointing at include/linux/bits.h and only fix the stale macro body
(1UL -> UL(1)) in v2.


I wonder if this is okay?

diff --git a/Documentation/dev-tools/checkpatch.rst 
b/Documentation/dev-tools/checkpatch.rst
index 6139a08c34cd8..99cb6fa0d90f6 100644
--- a/Documentation/dev-tools/checkpatch.rst
+++ b/Documentation/dev-tools/checkpatch.rst
@@ -796,7 +796,7 @@ Macros, Attributes and Symbols
      Defines like: 1 << <digit> could be BIT(digit).
      The BIT() macro is defined via include/linux/bits.h::

-      #define BIT(nr)         (1UL << (nr))
+      #define BIT(nr)         (UL(1) << (nr))

    **CONST_READ_MOSTLY**
      When a variable is tagged with the __read_mostly annotation, it is a

Best regards,
Hans Zhang

> 
>>   
>> -      #define BIT(nr)         (1UL << (nr))
>> +      #define BIT(nr)         (UL(1) << (nr))
>>   
>>     **CONST_READ_MOSTLY**
>>       When a variable is tagged with the __read_mostly annotation, it is a
> 

